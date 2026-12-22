/* Copyright (c) 2026 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#import <XCTest/XCTest.h>

#import "GMUFeature.h"
#import "GMUGeoJSONParser.h"
#import "GMUGeometryCollection.h"
#import "GMUPoint.h"
#import "GMUPolygon.h"

/**
 * Malformed GeoJSON must be ignored, not raise an exception. These tests are written in
 * Objective-C because Swift cannot catch an NSException.
 */
@interface GMUGeoJSONParserMalformedInputTest : XCTestCase
@end

@implementation GMUGeoJSONParserMalformedInputTest

/** Parses the JSON, failing the test if the parser throws. */
- (NSArray<GMUFeature *> *)featuresFromJSON:(NSString *)json {
  NSData *data = [json dataUsingEncoding:NSUTF8StringEncoding];
  GMUGeoJSONParser *parser = [[GMUGeoJSONParser alloc] initWithData:data];
  XCTAssertNoThrow([parser parse], @"%@", json);
  return parser.features;
}

- (void)assertNoFeaturesFromJSON:(NSString *)json {
  XCTAssertEqual([self featuresFromJSON:json].count, 0u, @"%@", json);
}

/** Returns the geometry of the only feature, or nil (failing the test) if it is not of the class. */
- (id)geometryOfClass:(Class)geometryClass inFeatures:(NSArray<GMUFeature *> *)features {
  XCTAssertEqual(features.count, 1u);
  id geometry = features.firstObject.geometry;
  XCTAssertTrue([geometry isKindOfClass:geometryClass], @"Geometry is %@, expected %@",
                [geometry class], geometryClass);
  return [geometry isKindOfClass:geometryClass] ? geometry : nil;
}

#pragma mark - Payloads from the vulnerability report

- (void)testTopLevelTypeIsNotAString {
  [self assertNoFeaturesFromJSON:@"{\"type\":123}"];
}

- (void)testGeometryIsNotADictionary {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Feature\",\"geometry\":[1]}"];
}

- (void)testGeometryHasNoType {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Feature\",\"geometry\":{}}"];
}

- (void)testBoundingBoxHasFewerThanFourElements {
  [self assertNoFeaturesFromJSON:
            @"{\"type\":\"FeatureCollection\",\"bbox\":[1,2],\"features\":[]}"];
}

- (void)testBoundingBoxIsNotAnArray {
  [self assertNoFeaturesFromJSON:
            @"{\"type\":\"FeatureCollection\",\"bbox\":\"x\",\"features\":[]}"];
}

- (void)testCoordinateHasFewerThanTwoElements {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Point\",\"coordinates\":[1]}"];
}

- (void)testCoordinatesIsNotAnArray {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Point\",\"coordinates\":42}"];
}

- (void)testFeaturesContainsNonDictionaryElements {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"FeatureCollection\",\"features\":[1,2]}"];
}

- (void)testFeaturesIsNotAnArray {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"FeatureCollection\",\"features\":\"x\"}"];
}

- (void)testLineStringContainsNonArrayElements {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"LineString\",\"coordinates\":[1,\"x\"]}"];
}

#pragma mark - A malformed geometry is rejected whole

- (void)testCoordinateElementsAreNotNumbers {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Point\",\"coordinates\":[\"a\",\"b\"]}"];
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Point\",\"coordinates\":[null,null]}"];
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Point\",\"coordinates\":[true,false]}"];
}

- (void)testGeometryWithOneMalformedPositionIsRejected {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"MultiPoint\",\"coordinates\":[[1,2],[3]]}"];
  [self assertNoFeaturesFromJSON:
            @"{\"type\":\"LineString\",\"coordinates\":[[1,2],[3],[4,5]]}"];
  [self assertNoFeaturesFromJSON:
            @"{\"type\":\"MultiLineString\",\"coordinates\":[[[1,2],[3,4]],[[5,6],7]]}"];
  [self assertNoFeaturesFromJSON:
            @"{\"type\":\"Polygon\",\"coordinates\":[[[0,0],[4,0],[4],[0,0]]]}"];
}

- (void)testPolygonWithMalformedOuterRingIsRejected {
  // The hole must not be promoted to the outer boundary.
  [self assertNoFeaturesFromJSON:@"{\"type\":\"Polygon\",\"coordinates\":"
                                 @"[7,[[1,1],[2,1],[2,2],[1,1]]]}"];
}

- (void)testMultiPolygonWithMalformedPolygonIsRejected {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"MultiPolygon\",\"coordinates\":"
                                 @"[[[[0,0],[4,0],[4,4],[0,0]]],\"x\"]}"];
}

- (void)testGeometriesIsNotAnArray {
  [self assertNoFeaturesFromJSON:@"{\"type\":\"GeometryCollection\",\"geometries\":7}"];
}

#pragma mark - Malformed members do not discard their well-formed siblings

- (void)testGeometryCollectionSkipsMalformedGeometries {
  NSArray<GMUFeature *> *features =
      [self featuresFromJSON:@"{\"type\":\"GeometryCollection\",\"geometries\":"
                             @"[1,\"x\",{},{\"type\":\"Point\",\"coordinates\":[1]},"
                             @"{\"type\":\"Point\",\"coordinates\":[1,2]}]}"];
  GMUGeometryCollection *collection = [self geometryOfClass:[GMUGeometryCollection class]
                                                 inFeatures:features];
  XCTAssertEqual(collection.geometries.count, 1u);
}

- (void)testFeatureCollectionSkipsMalformedFeatures {
  NSArray<GMUFeature *> *features = [self
      featuresFromJSON:@"{\"type\":\"FeatureCollection\",\"features\":[1,"
                       @"{\"type\":\"Feature\",\"geometry\":{\"type\":\"Point\",\"coordinates\":[1]}},"
                       @"{\"type\":\"Feature\",\"geometry\":{\"type\":\"Point\","
                       @"\"coordinates\":[1,2]}}]}"];
  GMUPoint *point = [self geometryOfClass:[GMUPoint class] inFeatures:features];
  XCTAssertNotNil(point);
  XCTAssertEqual(point.coordinate.latitude, 2.0);
  XCTAssertEqual(point.coordinate.longitude, 1.0);
}

- (void)testFeatureIgnoresMalformedMembers {
  NSArray<GMUFeature *> *features = [self
      featuresFromJSON:@"{\"type\":\"Feature\",\"id\":true,\"bbox\":[1,2,true,4],"
                       @"\"properties\":null,"
                       @"\"geometry\":{\"type\":\"Point\",\"coordinates\":[1,2]}}"];
  XCTAssertEqual(features.count, 1u);
  GMUFeature *feature = features.firstObject;
  XCTAssertNil(feature.identifier);
  XCTAssertNil(feature.boundingBox);
  XCTAssertEqual(feature.properties.count, 0u);
}

#pragma mark - Well-formed input

- (void)testNumericIdentifierIsConvertedToString {
  NSArray<GMUFeature *> *features = [self
      featuresFromJSON:@"{\"type\":\"Feature\",\"id\":42,"
                       @"\"geometry\":{\"type\":\"Point\",\"coordinates\":[1,2]}}"];
  XCTAssertEqualObjects(features.firstObject.identifier, @"42");
}

- (void)testPolygonWithHoleKeepsRingOrder {
  NSArray<GMUFeature *> *features =
      [self featuresFromJSON:@"{\"type\":\"Polygon\",\"coordinates\":"
                             @"[[[0,0],[4,0],[4,4],[0,0]],[[1,1],[2,1],[2,2],[1,1]]]}"];
  GMUPolygon *polygon = [self geometryOfClass:[GMUPolygon class] inFeatures:features];
  XCTAssertEqual(polygon.paths.count, 2u);
  XCTAssertEqual([polygon.paths.firstObject coordinateAtIndex:1].longitude, 4.0);
}

@end
