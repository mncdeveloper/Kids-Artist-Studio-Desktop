import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

/// Extension to provide dynamic access to lesson-specific localized strings.
///
/// This maps lesson IDs and step numbers to the corresponding generated 
/// getters in [AppLocalizations].
extension LearnLocalizationX on AppLocalizations {
  /// Returns the localized name for a category.
  String categoryName(String categoryId) {
    return switch (categoryId) {
      'animals' => learnCategory_animals,
      'nature' => learnCategory_nature,
      'vehicles' => learnCategory_vehicles,
      _ => categoryId, // Fallback to ID if not found
    };
  }

  /// Returns the localized title for a lesson.
  String lessonTitle(String lessonId) {
    return switch (lessonId) {
      'cat' => learnLesson_cat_title,
      'dog' => learnLesson_dog_title,
      'lion' => learnLesson_lion_title,
      'elephant' => learnLesson_elephant_title,
      'tree' => learnLesson_tree_title,
      'flower' => learnLesson_flower_title,
      'sun' => learnLesson_sun_lesson_title,
      'car' => learnLesson_car_lesson_title,
      'rocket' => learnLesson_rocket_lesson_title,
      'boat' => learnLesson_boat_title,
      'monkey' => learnLesson_monkey_title,
      'fish' => learnLesson_fish_title,
      'bird' => learnLesson_bird_title,
      'bunny' => learnLesson_bunny_title,
      'frog' => learnLesson_frog_title,
      'ladybug' => learnLesson_ladybug_title,
      'cherries' => learnLesson_cherries_title,
      'moon' => learnLesson_moon_title,
      'balloon' => learnLesson_balloon_title,
      'bicycle' => learnLesson_bicycle_title,
      _ => lessonId,
    };
  }

  /// Returns the localized description for a lesson.
  String lessonDescription(String lessonId) {
    return switch (lessonId) {
      'cat' => learnLesson_cat_description,
      'dog' => learnLesson_dog_description,
      'lion' => learnLesson_lion_description,
      'elephant' => learnLesson_elephant_description,
      'tree' => learnLesson_tree_description,
      'flower' => learnLesson_flower_description,
      'sun' => learnLesson_sun_lesson_description,
      'car' => learnLesson_car_lesson_description,
      'rocket' => learnLesson_rocket_lesson_description,
      'boat' => learnLesson_boat_description,
      'monkey' => learnLesson_monkey_description,
      'fish' => learnLesson_fish_description,
      'bird' => learnLesson_bird_description,
      'bunny' => learnLesson_bunny_description,
      'frog' => learnLesson_frog_description,
      'ladybug' => learnLesson_ladybug_description,
      'cherries' => learnLesson_cherries_description,
      'moon' => learnLesson_moon_description,
      'balloon' => learnLesson_balloon_description,
      'bicycle' => learnLesson_bicycle_description,
      _ => '',
    };
  }

  /// Returns the localized title for a specific lesson step.
  String stepTitle(String lessonId, int stepNumber) {
    final key = '${lessonId}_step$stepNumber';
    return switch (key) {
      'cat_step1' => learnLesson_cat_step1_title,
      'cat_step2' => learnLesson_cat_step2_title,
      'cat_step3' => learnLesson_cat_step3_title,
      'cat_step4' => learnLesson_cat_step4_title,
      'cat_step5' => learnLesson_cat_step5_title,
      'cat_step6' => learnLesson_cat_step6_title,
      
      'dog_step1' => learnLesson_dog_step1_title,
      'dog_step2' => learnLesson_dog_step2_title,
      'dog_step3' => learnLesson_dog_step3_title,
      'dog_step4' => learnLesson_dog_step4_title,
      'dog_step5' => learnLesson_dog_step5_title,
      'dog_step6' => learnLesson_dog_step6_title,
      
      'lion_step1' => learnLesson_lion_step1_title,
      'lion_step2' => learnLesson_lion_step2_title,
      'lion_step3' => learnLesson_lion_step3_title,
      'lion_step4' => learnLesson_lion_step4_title,
      'lion_step5' => learnLesson_lion_step5_title,
      
      'elephant_step1' => learnLesson_elephant_step1_title,
      'elephant_step2' => learnLesson_elephant_step2_title,
      'elephant_step3' => learnLesson_elephant_step3_title,
      'elephant_step4' => learnLesson_elephant_step4_title,
      'elephant_step5' => learnLesson_elephant_step5_title,
      'elephant_step6' => learnLesson_elephant_step6_title,
      
      'tree_step1' => learnLesson_tree_step1_title,
      'tree_step2' => learnLesson_tree_step2_title,
      'tree_step3' => learnLesson_tree_step3_title,
      'tree_step4' => learnLesson_tree_step4_title,
      
      'flower_step1' => learnLesson_flower_step1_title,
      'flower_step2' => learnLesson_flower_step2_title,
      'flower_step3' => learnLesson_flower_step3_title,
      'flower_step4' => learnLesson_flower_step4_title,
      
      'sun_step1' => learnLesson_sun_lesson_step1_title,
      'sun_step2' => learnLesson_sun_lesson_step2_title,
      'sun_step3' => learnLesson_sun_lesson_step3_title,
      'sun_step4' => learnLesson_sun_lesson_step4_title,
      
      'car_step1' => learnLesson_car_lesson_step1_title,
      'car_step2' => learnLesson_car_lesson_step2_title,
      'car_step3' => learnLesson_car_lesson_step3_title,
      'car_step4' => learnLesson_car_lesson_step4_title,
      
      'rocket_step1' => learnLesson_rocket_lesson_step1_title,
      'rocket_step2' => learnLesson_rocket_lesson_step2_title,
      'rocket_step3' => learnLesson_rocket_lesson_step3_title,
      'rocket_step4' => learnLesson_rocket_lesson_step4_title,
      
      'boat_step1' => learnLesson_boat_step1_title,
      'boat_step2' => learnLesson_boat_step2_title,
      'boat_step3' => learnLesson_boat_step3_title,
      'boat_step4' => learnLesson_boat_step4_title,
      
      'monkey_step1' => learnLesson_monkey_step1_title,
      'monkey_step2' => learnLesson_monkey_step2_title,
      'monkey_step3' => learnLesson_monkey_step3_title,
      'monkey_step4' => learnLesson_monkey_step4_title,
      'monkey_step5' => learnLesson_monkey_step5_title,
      'monkey_step6' => learnLesson_monkey_step6_title,
      
      'fish_step1' => learnLesson_fish_step1_title,
      'fish_step2' => learnLesson_fish_step2_title,
      'fish_step3' => learnLesson_fish_step3_title,
      'fish_step4' => learnLesson_fish_step4_title,
      'fish_step5' => learnLesson_fish_step5_title,
      
      'bird_step1' => learnLesson_bird_step1_title,
      'bird_step2' => learnLesson_bird_step2_title,
      'bird_step3' => learnLesson_bird_step3_title,
      'bird_step4' => learnLesson_bird_step4_title,
      'bird_step5' => learnLesson_bird_step5_title,
      
      'bunny_step1' => learnLesson_bunny_step1_title,
      'bunny_step2' => learnLesson_bunny_step2_title,
      'bunny_step3' => learnLesson_bunny_step3_title,
      'bunny_step4' => learnLesson_bunny_step4_title,
      'bunny_step5' => learnLesson_bunny_step5_title,
      
      'frog_step1' => learnLesson_frog_step1_title,
      'frog_step2' => learnLesson_frog_step2_title,
      'frog_step3' => learnLesson_frog_step3_title,
      'frog_step4' => learnLesson_frog_step4_title,
      'frog_step5' => learnLesson_frog_step5_title,
      
      'ladybug_step1' => learnLesson_ladybug_step1_title,
      'ladybug_step2' => learnLesson_ladybug_step2_title,
      'ladybug_step3' => learnLesson_ladybug_step3_title,
      'ladybug_step4' => learnLesson_ladybug_step4_title,
      'ladybug_step5' => learnLesson_ladybug_step5_title,
      
      'cherries_step1' => learnLesson_cherries_step1_title,
      'cherries_step2' => learnLesson_cherries_step2_title,
      'cherries_step3' => learnLesson_cherries_step3_title,
      
      'moon_step1' => learnLesson_moon_step1_title,
      'moon_step2' => learnLesson_moon_step2_title,
      'moon_step3' => learnLesson_moon_step3_title,
      
      'balloon_step1' => learnLesson_balloon_step1_title,
      'balloon_step2' => learnLesson_balloon_step2_title,
      'balloon_step3' => learnLesson_balloon_step3_title,
      'balloon_step4' => learnLesson_balloon_step4_title,
      
      'bicycle_step1' => learnLesson_bicycle_step1_title,
      'bicycle_step2' => learnLesson_bicycle_step2_title,
      'bicycle_step3' => learnLesson_bicycle_step3_title,
      'bicycle_step4' => learnLesson_bicycle_step4_title,
      
      _ => 'Step $stepNumber',
    };
  }

  /// Returns the localized instruction for a specific lesson step.
  String stepInstruction(String lessonId, int stepNumber) {
    final key = '${lessonId}_step$stepNumber';
    return switch (key) {
      'cat_step1' => learnLesson_cat_step1_instruction,
      'cat_step2' => learnLesson_cat_step2_instruction,
      'cat_step3' => learnLesson_cat_step3_instruction,
      'cat_step4' => learnLesson_cat_step4_instruction,
      'cat_step5' => learnLesson_cat_step5_instruction,
      'cat_step6' => learnLesson_cat_step6_instruction,
      
      'dog_step1' => learnLesson_dog_step1_instruction,
      'dog_step2' => learnLesson_dog_step2_instruction,
      'dog_step3' => learnLesson_dog_step3_instruction,
      'dog_step4' => learnLesson_dog_step4_instruction,
      'dog_step5' => learnLesson_dog_step5_instruction,
      'dog_step6' => learnLesson_dog_step6_instruction,
      
      'lion_step1' => learnLesson_lion_step1_instruction,
      'lion_step2' => learnLesson_lion_step2_instruction,
      'lion_step3' => learnLesson_lion_step3_instruction,
      'lion_step4' => learnLesson_lion_step4_instruction,
      'lion_step5' => learnLesson_lion_step5_instruction,
      
      'elephant_step1' => learnLesson_elephant_step1_instruction,
      'elephant_step2' => learnLesson_elephant_step2_instruction,
      'elephant_step3' => learnLesson_elephant_step3_instruction,
      'elephant_step4' => learnLesson_elephant_step4_instruction,
      'elephant_step5' => learnLesson_elephant_step5_instruction,
      'elephant_step6' => learnLesson_elephant_step6_instruction,
      
      'tree_step1' => learnLesson_tree_step1_instruction,
      'tree_step2' => learnLesson_tree_step2_instruction,
      'tree_step3' => learnLesson_tree_step3_instruction,
      'tree_step4' => learnLesson_tree_step4_instruction,
      
      'flower_step1' => learnLesson_flower_step1_instruction,
      'flower_step2' => learnLesson_flower_step2_instruction,
      'flower_step3' => learnLesson_flower_step3_instruction,
      'flower_step4' => learnLesson_flower_step4_instruction,
      
      'sun_step1' => learnLesson_sun_lesson_step1_instruction,
      'sun_step2' => learnLesson_sun_lesson_step2_instruction,
      'sun_step3' => learnLesson_sun_lesson_step3_instruction,
      'sun_step4' => learnLesson_sun_lesson_step4_instruction,
      
      'car_step1' => learnLesson_car_lesson_step1_instruction,
      'car_step2' => learnLesson_car_lesson_step2_instruction,
      'car_step3' => learnLesson_car_lesson_step3_instruction,
      'car_step4' => learnLesson_car_lesson_step4_instruction,
      
      'rocket_step1' => learnLesson_rocket_lesson_step1_instruction,
      'rocket_step2' => learnLesson_rocket_lesson_step2_instruction,
      'rocket_step3' => learnLesson_rocket_lesson_step3_instruction,
      'rocket_step4' => learnLesson_rocket_lesson_step4_instruction,
      
      'boat_step1' => learnLesson_boat_step1_instruction,
      'boat_step2' => learnLesson_boat_step2_instruction,
      'boat_step3' => learnLesson_boat_step3_instruction,
      'boat_step4' => learnLesson_boat_step4_instruction,
      
      'monkey_step1' => learnLesson_monkey_step1_instruction,
      'monkey_step2' => learnLesson_monkey_step2_instruction,
      'monkey_step3' => learnLesson_monkey_step3_instruction,
      'monkey_step4' => learnLesson_monkey_step4_instruction,
      'monkey_step5' => learnLesson_monkey_step5_instruction,
      'monkey_step6' => learnLesson_monkey_step6_instruction,
      
      'fish_step1' => learnLesson_fish_step1_instruction,
      'fish_step2' => learnLesson_fish_step2_instruction,
      'fish_step3' => learnLesson_fish_step3_instruction,
      'fish_step4' => learnLesson_fish_step4_instruction,
      'fish_step5' => learnLesson_fish_step5_instruction,
      
      'bird_step1' => learnLesson_bird_step1_instruction,
      'bird_step2' => learnLesson_bird_step2_instruction,
      'bird_step3' => learnLesson_bird_step3_instruction,
      'bird_step4' => learnLesson_bird_step4_instruction,
      'bird_step5' => learnLesson_bird_step5_instruction,
      
      'bunny_step1' => learnLesson_bunny_step1_instruction,
      'bunny_step2' => learnLesson_bunny_step2_instruction,
      'bunny_step3' => learnLesson_bunny_step3_instruction,
      'bunny_step4' => learnLesson_bunny_step4_instruction,
      'bunny_step5' => learnLesson_bunny_step5_instruction,
      
      'frog_step1' => learnLesson_frog_step1_instruction,
      'frog_step2' => learnLesson_frog_step2_instruction,
      'frog_step3' => learnLesson_frog_step3_instruction,
      'frog_step4' => learnLesson_frog_step4_instruction,
      'frog_step5' => learnLesson_frog_step5_instruction,
      
      'ladybug_step1' => learnLesson_ladybug_step1_instruction,
      'ladybug_step2' => learnLesson_ladybug_step2_instruction,
      'ladybug_step3' => learnLesson_ladybug_step3_instruction,
      'ladybug_step4' => learnLesson_ladybug_step4_instruction,
      'ladybug_step5' => learnLesson_ladybug_step5_instruction,
      
      'cherries_step1' => learnLesson_cherries_step1_instruction,
      'cherries_step2' => learnLesson_cherries_step2_instruction,
      'cherries_step3' => learnLesson_cherries_step3_instruction,
      
      'moon_step1' => learnLesson_moon_step1_instruction,
      'moon_step2' => learnLesson_moon_step2_instruction,
      'moon_step3' => learnLesson_moon_step3_instruction,
      
      'balloon_step1' => learnLesson_balloon_step1_instruction,
      'balloon_step2' => learnLesson_balloon_step2_instruction,
      'balloon_step3' => learnLesson_balloon_step3_instruction,
      'balloon_step4' => learnLesson_balloon_step4_instruction,
      
      'bicycle_step1' => learnLesson_bicycle_step1_instruction,
      'bicycle_step2' => learnLesson_bicycle_step2_instruction,
      'bicycle_step3' => learnLesson_bicycle_step3_instruction,
      'bicycle_step4' => learnLesson_bicycle_step4_instruction,
      
      _ => '',
    };
  }

  /// Returns the localized tip for a specific lesson step.
  String? stepTip(String lessonId, int stepNumber) {
    final key = '${lessonId}_step$stepNumber';
    return switch (key) {
      'cat_step1' => learnLesson_cat_step1_tip,
      'cat_step2' => learnLesson_cat_step2_tip,
      _ => null,
    };
  }

  /// Returns the localized practice prompt for a specific lesson step.
  String stepPracticePrompt(String lessonId, int stepNumber) {
    final key = '${lessonId}_step$stepNumber';
    return switch (key) {
      'cat_step1' => learnLesson_cat_step1_practicePrompt,
      'cat_step2' => learnLesson_cat_step2_practicePrompt,
      'cat_step3' => learnLesson_cat_step3_practicePrompt,
      'cat_step4' => learnLesson_cat_step4_practicePrompt,
      'cat_step5' => learnLesson_cat_step5_practicePrompt,
      'cat_step6' => learnLesson_cat_step6_practicePrompt,
      
      'dog_step1' => learnLesson_dog_step1_practicePrompt,
      'dog_step2' => learnLesson_dog_step2_practicePrompt,
      'dog_step3' => learnLesson_dog_step3_practicePrompt,
      'dog_step4' => learnLesson_dog_step4_practicePrompt,
      'dog_step5' => learnLesson_dog_step5_practicePrompt,
      'dog_step6' => learnLesson_dog_step6_practicePrompt,
      
      'lion_step1' => learnLesson_lion_step1_practicePrompt,
      'lion_step2' => learnLesson_lion_step2_practicePrompt,
      'lion_step3' => learnLesson_lion_step3_practicePrompt,
      'lion_step4' => learnLesson_lion_step4_practicePrompt,
      'lion_step5' => learnLesson_lion_step5_practicePrompt,
      
      'elephant_step1' => learnLesson_elephant_step1_practicePrompt,
      'elephant_step2' => learnLesson_elephant_step2_practicePrompt,
      'elephant_step3' => learnLesson_elephant_step3_practicePrompt,
      'elephant_step4' => learnLesson_elephant_step4_practicePrompt,
      'elephant_step5' => learnLesson_elephant_step5_practicePrompt,
      'elephant_step6' => learnLesson_elephant_step6_practicePrompt,
      
      'tree_step1' => learnLesson_tree_step1_practicePrompt,
      'tree_step2' => learnLesson_tree_step2_practicePrompt,
      'tree_step3' => learnLesson_tree_step3_practicePrompt,
      'tree_step4' => learnLesson_tree_step4_practicePrompt,
      
      'flower_step1' => learnLesson_flower_step1_practicePrompt,
      'flower_step2' => learnLesson_flower_step2_practicePrompt,
      'flower_step3' => learnLesson_flower_step3_practicePrompt,
      'flower_step4' => learnLesson_flower_step4_practicePrompt,
      
      'sun_step1' => learnLesson_sun_lesson_step1_practicePrompt,
      'sun_step2' => learnLesson_sun_lesson_step2_practicePrompt,
      'sun_step3' => learnLesson_sun_lesson_step3_practicePrompt,
      'sun_step4' => learnLesson_sun_lesson_step4_practicePrompt,
      
      'car_step1' => learnLesson_car_lesson_step1_practicePrompt,
      'car_step2' => learnLesson_car_lesson_step2_practicePrompt,
      'car_step3' => learnLesson_car_lesson_step3_practicePrompt,
      'car_step4' => learnLesson_car_lesson_step4_practicePrompt,
      
      'rocket_step1' => learnLesson_rocket_lesson_step1_practicePrompt,
      'rocket_step2' => learnLesson_rocket_lesson_step2_practicePrompt,
      'rocket_step3' => learnLesson_rocket_lesson_step3_practicePrompt,
      'rocket_step4' => learnLesson_rocket_lesson_step4_practicePrompt,
      
      'boat_step1' => learnLesson_boat_step1_practicePrompt,
      'boat_step2' => learnLesson_boat_step2_practicePrompt,
      'boat_step3' => learnLesson_boat_step3_practicePrompt,
      'boat_step4' => learnLesson_boat_step4_practicePrompt,
      
      'monkey_step1' => learnLesson_monkey_step1_practicePrompt,
      'monkey_step2' => learnLesson_monkey_step2_practicePrompt,
      'monkey_step3' => learnLesson_monkey_step3_practicePrompt,
      'monkey_step4' => learnLesson_monkey_step4_practicePrompt,
      'monkey_step5' => learnLesson_monkey_step5_practicePrompt,
      'monkey_step6' => learnLesson_monkey_step6_practicePrompt,
      
      'fish_step1' => learnLesson_fish_step1_practicePrompt,
      'fish_step2' => learnLesson_fish_step2_practicePrompt,
      'fish_step3' => learnLesson_fish_step3_practicePrompt,
      'fish_step4' => learnLesson_fish_step4_practicePrompt,
      'fish_step5' => learnLesson_fish_step5_practicePrompt,
      
      'bird_step1' => learnLesson_bird_step1_practicePrompt,
      'bird_step2' => learnLesson_bird_step2_practicePrompt,
      'bird_step3' => learnLesson_bird_step3_practicePrompt,
      'bird_step4' => learnLesson_bird_step4_practicePrompt,
      'bird_step5' => learnLesson_bird_step5_practicePrompt,
      
      'bunny_step1' => learnLesson_bunny_step1_practicePrompt,
      'bunny_step2' => learnLesson_bunny_step2_practicePrompt,
      'bunny_step3' => learnLesson_bunny_step3_practicePrompt,
      'bunny_step4' => learnLesson_bunny_step4_practicePrompt,
      'bunny_step5' => learnLesson_bunny_step5_practicePrompt,
      
      'frog_step1' => learnLesson_frog_step1_practicePrompt,
      'frog_step2' => learnLesson_frog_step2_practicePrompt,
      'frog_step3' => learnLesson_frog_step3_practicePrompt,
      'frog_step4' => learnLesson_frog_step4_practicePrompt,
      'frog_step5' => learnLesson_frog_step5_practicePrompt,
      
      'ladybug_step1' => learnLesson_ladybug_step1_practicePrompt,
      'ladybug_step2' => learnLesson_ladybug_step2_practicePrompt,
      'ladybug_step3' => learnLesson_ladybug_step3_practicePrompt,
      'ladybug_step4' => learnLesson_ladybug_step4_practicePrompt,
      'ladybug_step5' => learnLesson_ladybug_step5_practicePrompt,
      
      'cherries_step1' => learnLesson_cherries_step1_practicePrompt,
      'cherries_step2' => learnLesson_cherries_step2_practicePrompt,
      'cherries_step3' => learnLesson_cherries_step3_practicePrompt,
      
      'moon_step1' => learnLesson_moon_step1_practicePrompt,
      'moon_step2' => learnLesson_moon_step2_practicePrompt,
      'moon_step3' => learnLesson_moon_step3_practicePrompt,
      
      'balloon_step1' => learnLesson_balloon_step1_practicePrompt,
      'balloon_step2' => learnLesson_balloon_step2_practicePrompt,
      'balloon_step3' => learnLesson_balloon_step3_practicePrompt,
      'balloon_step4' => learnLesson_balloon_step4_practicePrompt,
      
      'bicycle_step1' => learnLesson_bicycle_step1_practicePrompt,
      'bicycle_step2' => learnLesson_bicycle_step2_practicePrompt,
      'bicycle_step3' => learnLesson_bicycle_step3_practicePrompt,
      'bicycle_step4' => learnLesson_bicycle_step4_practicePrompt,
      
      _ => learnNowYouTry, // Generic fallback
    };
  }
}
