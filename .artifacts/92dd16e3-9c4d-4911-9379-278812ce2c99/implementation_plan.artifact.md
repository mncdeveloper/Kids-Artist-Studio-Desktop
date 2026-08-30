# Implementation Plan - Update Lesson Thumbnails and Clean Up

Update the lesson catalog to use the provided images for `sun`, `car`, and `rocket` lessons, rename their IDs to match the user's naming convention, and remove unnecessary files.

## User Review Required

> [!IMPORTANT]
> The lesson IDs for `sun`, `car`, and `rocket` will be updated to `sun_lesson`, `car_lesson`, and `rocket_lesson`. This change is safe as navigation is dynamic, but any saved progress (if implemented) would be keyed to these IDs.

## Proposed Changes

### [Learn Feature]

#### [MODIFY] [lesson_catalog.dart](file:///D:/Play Console/KidsDrawPro/lib/features/learn/domain/entities/lesson_catalog.dart)
- Rename `id: 'sun'` to `id: 'sun_lesson'`.
- Rename `id: 'car'` to `id: 'car_lesson'`.
- Rename `id: 'rocket'` to `id: 'rocket_lesson'`.
- Ensure `thumbnailAsset` paths are correct:
    - `assets/illustrations/sun.png`
    - `assets/illustrations/car.png`
    - `assets/illustrations/rocket.png`

#### [DELETE] [kitten.svg](file:///D:/Play Console/KidsDrawPro/kitten.svg)
- Remove unused placeholder file.

## Verification Plan

### Automated Tests
- No automated tests required for these asset and ID changes, but existing tests should pass.

### Manual Verification
- Verify that the Learn page shows the new thumbnails for Sun, Car, and Rocket lessons.
- Verify that tapping these lessons still opens the correct details and viewer pages.
