//
//  L10n.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 14/2/26.
//

import Foundation

enum L10n {
    static let appName = NSLocalizedString("app.name", comment: "")
    
    // MARK: - Header
    static let headerStats = NSLocalizedString("header.stats", comment: "")
    static let headerLearn = NSLocalizedString("header.learn", comment: "")
    
    // MARK: - Side Menu
    static let menuPractice = NSLocalizedString("menu.practice", comment: "")
    static let menuStatistics = NSLocalizedString("menu.statistics", comment: "")
    static let menuLearning = NSLocalizedString("menu.learning", comment: "")
    static let menuProfile = NSLocalizedString("menu.profile", comment: "")
    static let menuSettings = NSLocalizedString("menu.settings", comment: "")
    
    // MARK: - Empty State
    static let emptyTitle = NSLocalizedString("empty.title", comment: "")
    static let emptySubtitle = NSLocalizedString("empty.subtitle", comment: "")
    static let emptyRetry = NSLocalizedString("empty.retry", comment: "")
    
    // MARK: - Feedback
    static let feedbackCorrect = NSLocalizedString("feedback.correct", comment: "")
    static let feedbackIncorrect = NSLocalizedString("feedback.incorrect", comment: "")
    static let feedbackCorrectOption = NSLocalizedString("feedback.correct_option", comment: "")
    static let feedbackNext = NSLocalizedString("feedback.next", comment: "")
    
    // MARK: - Onboarding
    static func onboardingStepOf(_ current: Int, _ total: Int) -> String {
        String(format: NSLocalizedString("onboarding.step_of", comment: ""), current, total)
    }
    static let onboardingNext = NSLocalizedString("onboarding.next", comment: "")
    static let onboardingFinish = NSLocalizedString("onboarding.finish", comment: "")
    
    static let onboardingQ1Category = NSLocalizedString("onboarding.q1.category", comment: "")
    static let onboardingQ1Question = NSLocalizedString("onboarding.q1.question", comment: "")
    static let onboardingQ1Opt1 = NSLocalizedString("onboarding.q1.opt1", comment: "")
    static let onboardingQ1Opt2 = NSLocalizedString("onboarding.q1.opt2", comment: "")
    static let onboardingQ1Opt3 = NSLocalizedString("onboarding.q1.opt3", comment: "")
    static let onboardingQ1Opt4 = NSLocalizedString("onboarding.q1.opt4", comment: "")
    
    static let onboardingQ2Category = NSLocalizedString("onboarding.q2.category", comment: "")
    static let onboardingQ2Question = NSLocalizedString("onboarding.q2.question", comment: "")
    static let onboardingQ2Opt1 = NSLocalizedString("onboarding.q2.opt1", comment: "")
    static let onboardingQ2Opt2 = NSLocalizedString("onboarding.q2.opt2", comment: "")
    static let onboardingQ2Opt3 = NSLocalizedString("onboarding.q2.opt3", comment: "")
    static let onboardingQ2Opt4 = NSLocalizedString("onboarding.q2.opt4", comment: "")
    static let onboardingQ2Opt5 = NSLocalizedString("onboarding.q2.opt5", comment: "")
    
    static let onboardingQ3Category = NSLocalizedString("onboarding.q3.category", comment: "")
    static let onboardingQ3Question = NSLocalizedString("onboarding.q3.question", comment: "")
    static let onboardingQ3Opt1 = NSLocalizedString("onboarding.q3.opt1", comment: "")
    static let onboardingQ3Opt2 = NSLocalizedString("onboarding.q3.opt2", comment: "")
    static let onboardingQ3Opt3 = NSLocalizedString("onboarding.q3.opt3", comment: "")
    static let onboardingQ3Opt4 = NSLocalizedString("onboarding.q3.opt4", comment: "")
    static let onboardingQ3Opt5 = NSLocalizedString("onboarding.q3.opt5", comment: "")
    
    static let onboardingQ4Category = NSLocalizedString("onboarding.q4.category", comment: "")
    static let onboardingQ4Question = NSLocalizedString("onboarding.q4.question", comment: "")
    static let onboardingQ4Opt1 = NSLocalizedString("onboarding.q4.opt1", comment: "")
    static let onboardingQ4Opt2 = NSLocalizedString("onboarding.q4.opt2", comment: "")
    static let onboardingQ4Opt3 = NSLocalizedString("onboarding.q4.opt3", comment: "")
    static let onboardingQ4Opt4 = NSLocalizedString("onboarding.q4.opt4", comment: "")
    static let onboardingQ4Opt5 = NSLocalizedString("onboarding.q4.opt5", comment: "")
    
    static let onboardingQ5Category = NSLocalizedString("onboarding.q5.category", comment: "")
    static let onboardingQ5Question = NSLocalizedString("onboarding.q5.question", comment: "")
    static let onboardingQ5Opt1 = NSLocalizedString("onboarding.q5.opt1", comment: "")
    static let onboardingQ5Opt2 = NSLocalizedString("onboarding.q5.opt2", comment: "")
    static let onboardingQ5Opt3 = NSLocalizedString("onboarding.q5.opt3", comment: "")
    static let onboardingQ5Opt4 = NSLocalizedString("onboarding.q5.opt4", comment: "")
    static let onboardingQ5Opt5 = NSLocalizedString("onboarding.q5.opt5", comment: "")
    
    static let onboardingQ6Category = NSLocalizedString("onboarding.q6.category", comment: "")
    static let onboardingQ6Question = NSLocalizedString("onboarding.q6.question", comment: "")
    static let onboardingQ6Opt1 = NSLocalizedString("onboarding.q6.opt1", comment: "")
    static let onboardingQ6Opt2 = NSLocalizedString("onboarding.q6.opt2", comment: "")
    static let onboardingQ6Opt3 = NSLocalizedString("onboarding.q6.opt3", comment: "")
    static let onboardingQ6Opt4 = NSLocalizedString("onboarding.q6.opt4", comment: "")
    
    static let onboardingQ7Category = NSLocalizedString("onboarding.q7.category", comment: "")
    static let onboardingQ7Question = NSLocalizedString("onboarding.q7.question", comment: "")
    static let onboardingQ7Opt1 = NSLocalizedString("onboarding.q7.opt1", comment: "")
    static let onboardingQ7Opt2 = NSLocalizedString("onboarding.q7.opt2", comment: "")
    static let onboardingQ7Opt3 = NSLocalizedString("onboarding.q7.opt3", comment: "")
    static let onboardingQ7Opt4 = NSLocalizedString("onboarding.q7.opt4", comment: "")
    static let onboardingQ7Opt5 = NSLocalizedString("onboarding.q7.opt5", comment: "")
    
    static let onboardingQ8Category = NSLocalizedString("onboarding.q8.category", comment: "")
    static let onboardingQ8Question = NSLocalizedString("onboarding.q8.question", comment: "")
    static let onboardingQ8Opt1 = NSLocalizedString("onboarding.q8.opt1", comment: "")
    static let onboardingQ8Opt2 = NSLocalizedString("onboarding.q8.opt2", comment: "")
    static let onboardingQ8Opt3 = NSLocalizedString("onboarding.q8.opt3", comment: "")
    static let onboardingQ8Opt4 = NSLocalizedString("onboarding.q8.opt4", comment: "")
    
    static let paywallTitle = NSLocalizedString("onboarding.paywall.title", comment: "")
    static func paywallSubtitle(_ format: String) -> String {
        String(format: NSLocalizedString("onboarding.paywall.subtitle", comment: ""), format)
    }
    static let paywallFeature1 = NSLocalizedString("onboarding.paywall.feature1", comment: "")
    static let paywallFeature2 = NSLocalizedString("onboarding.paywall.feature2", comment: "")
    static let paywallFeature3 = NSLocalizedString("onboarding.paywall.feature3", comment: "")
    static let paywallFeature4 = NSLocalizedString("onboarding.paywall.feature4", comment: "")
    static let paywallWeekly = NSLocalizedString("onboarding.paywall.weekly", comment: "")
    static let paywallWeeklyPrice = NSLocalizedString("onboarding.paywall.weekly_price", comment: "")
    static let paywallMonthly = NSLocalizedString("onboarding.paywall.monthly", comment: "")
    static let paywallMonthlyPrice = NSLocalizedString("onboarding.paywall.monthly_price", comment: "")
    static let paywallAnnual = NSLocalizedString("onboarding.paywall.annual", comment: "")
    static let paywallAnnualPrice = NSLocalizedString("onboarding.paywall.annual_price", comment: "")
    static let paywallAnnualSave = NSLocalizedString("onboarding.paywall.annual_save", comment: "")
    static let paywallButton = NSLocalizedString("onboarding.paywall.button", comment: "")
    static let paywallFree = NSLocalizedString("onboarding.paywall.free", comment: "")
    static let paywallRestore = NSLocalizedString("onboarding.paywall.restore", comment: "")
    
    // MARK: - Stats
    static let statsTitle = NSLocalizedString("stats.title", comment: "")
    static let statsSubtitle = NSLocalizedString("stats.subtitle", comment: "")
    static let statsGlobalScore = NSLocalizedString("stats.global_score", comment: "")
    static func statsSituationsPlayed(_ count: Int) -> String {
        String(format: NSLocalizedString("stats.situations_played", comment: ""), count)
    }
    static let statsMistakesButton = NSLocalizedString("stats.mistakes_button", comment: "")
    static let statsMistakesSubtitle = NSLocalizedString("stats.mistakes_subtitle", comment: "")
    static let statsCoachTitle = NSLocalizedString("stats.coach_title", comment: "")
    static let statsPositionTitle = NSLocalizedString("stats.position_title", comment: "")
    static func statsSituationsCount(_ count: Int) -> String {
        String(format: NSLocalizedString("stats.situations_count", comment: ""), count)
    }
    static let statsEmptyTitle = NSLocalizedString("stats.empty_title", comment: "")
    static let statsEmptySubtitle = NSLocalizedString("stats.empty_subtitle", comment: "")
    static let statsShowPositions = NSLocalizedString("stats.show_positions", comment: "")
    static let statsHidePositions = NSLocalizedString("stats.hide_positions", comment: "")
    static let statsTierImprovable = NSLocalizedString("stats.tier.improvable", comment: "")
    static let statsTierGood = NSLocalizedString("stats.tier.good", comment: "")
    static let statsTierExcellent = NSLocalizedString("stats.tier.excellent", comment: "")
    
    // MARK: - Coach Feedback
    static let coachNotEnoughData = NSLocalizedString("coach.not_enough_data", comment: "")
    static let coachNeedMorePositions = NSLocalizedString("coach.need_more_positions", comment: "")
    static func coachBestPosition(_ position: String, _ accuracy: Int) -> String {
        String(format: NSLocalizedString("coach.best_position", comment: ""), position, accuracy)
    }
    static func coachWorstPosition(_ position: String, _ accuracy: Int) -> String {
        String(format: NSLocalizedString("coach.worst_position", comment: ""), position, accuracy)
    }
    static let coachBlindsWeak = NSLocalizedString("coach.blinds_weak", comment: "")
    static let coachBlindsStrong = NSLocalizedString("coach.blinds_strong", comment: "")
    static let coachBalanced = NSLocalizedString("coach.balanced", comment: "")
    
    // MARK: - Mistakes
    static let mistakesTitle = NSLocalizedString("mistakes.title", comment: "")
    static let mistakesSubtitle = NSLocalizedString("mistakes.subtitle", comment: "")
    static let mistakesEmptyTitle = NSLocalizedString("mistakes.empty_title", comment: "")
    static let mistakesEmptySubtitle = NSLocalizedString("mistakes.empty_subtitle", comment: "")
    static let mistakesTip = NSLocalizedString("mistakes.tip", comment: "")
    static func mistakesFailCount(_ count: Int) -> String {
        String(format: NSLocalizedString("mistakes.fail_count", comment: ""), count)
    }
    static let mistakesFilterAll = NSLocalizedString("mistakes.filter_all", comment: "")
    static let mistakesSortDate = NSLocalizedString("mistakes.sort_date", comment: "")
    static let mistakesSortPosition = NSLocalizedString("mistakes.sort_position", comment: "")
    static let mistakesSortDifficulty = NSLocalizedString("mistakes.sort_difficulty", comment: "")
    
    // MARK: - Retry
    static let retryBadge = NSLocalizedString("retry.badge", comment: "")
    
    // MARK: - Learning
    static let learningTitle = NSLocalizedString("learning.title", comment: "")
    static let learningSubtitle = NSLocalizedString("learning.subtitle", comment: "")
    static let learningTipsTitle = NSLocalizedString("learning.tips_title", comment: "")
    static let learningTipsSubtitle = NSLocalizedString("learning.tips_subtitle", comment: "")
    static let learningRangesTitle = NSLocalizedString("learning.ranges_title", comment: "")
    static let learningRangesSubtitle = NSLocalizedString("learning.ranges_subtitle", comment: "")
    static let learningCalculatorTitle = NSLocalizedString("learning.calculator_title", comment: "")
    static let learningCalculatorSubtitle = NSLocalizedString("learning.calculator_subtitle", comment: "")
    static let learningGlossaryTitle = NSLocalizedString("learning.glossary_title", comment: "")
    static let learningGlossarySubtitle = NSLocalizedString("learning.glossary_subtitle", comment: "")
    static let learningQuickTip = NSLocalizedString("learning.quick_tip", comment: "")
    
    // MARK: - Tips
    static let tipsTitle = NSLocalizedString("tips.title", comment: "")
    static let tipsSubtitle = NSLocalizedString("tips.subtitle", comment: "")
    
    // MARK: - Ranges
    static let rangesTitle = NSLocalizedString("ranges.title", comment: "")
    static let rangesSubtitle = NSLocalizedString("ranges.subtitle", comment: "")
    static let rangesInfo = NSLocalizedString("ranges.info", comment: "")
    static let rangesOpen = NSLocalizedString("ranges.open", comment: "")
    static let ranges3Bet = NSLocalizedString("ranges.3bet", comment: "")
    static let rangesBBDescription = NSLocalizedString("ranges.bb_description", comment: "")
    
    // MARK: - Calculator
    static let calcTitle = NSLocalizedString("calc.title", comment: "")
    static let calcSubtitle = NSLocalizedString("calc.subtitle", comment: "")
    static let calcPotSize = NSLocalizedString("calc.pot_size", comment: "")
    static let calcBetToCall = NSLocalizedString("calc.bet_to_call", comment: "")
    static let calcOutsLabel = NSLocalizedString("calc.outs_label", comment: "")
    static let calcPotPlaceholder = NSLocalizedString("calc.pot_placeholder", comment: "")
    static let calcBetPlaceholder = NSLocalizedString("calc.bet_placeholder", comment: "")
    static let calcOutsPlaceholder = NSLocalizedString("calc.outs_placeholder", comment: "")
    static let calcResults = NSLocalizedString("calc.results", comment: "")
    static let calcPotOdds = NSLocalizedString("calc.pot_odds", comment: "")
    static let calcRequiredEquity = NSLocalizedString("calc.required_equity", comment: "")
    static let calcOutsEquity = NSLocalizedString("calc.outs_equity", comment: "")
    static let calcCallEV = NSLocalizedString("calc.call_ev", comment: "")
    static let calcFoldEV = NSLocalizedString("calc.fold_ev", comment: "")
    static let calcOutsReference = NSLocalizedString("calc.outs_reference", comment: "")
    static let calcFlushDraw = NSLocalizedString("calc.flush_draw", comment: "")
    static let calcOESD = NSLocalizedString("calc.oesd", comment: "")
    static let calcGutshot = NSLocalizedString("calc.gutshot", comment: "")
    static let calcOvercards = NSLocalizedString("calc.overcards", comment: "")
    static let calcSet = NSLocalizedString("calc.set", comment: "")
    static let calcComboDraw = NSLocalizedString("calc.combo_draw", comment: "")
    
    // MARK: - Glossary
    static let glossaryTitle = NSLocalizedString("glossary.title", comment: "")
    static let glossarySubtitle = NSLocalizedString("glossary.subtitle", comment: "")
    static let glossarySearch = NSLocalizedString("glossary.search", comment: "")
    static let glossaryNoResults = NSLocalizedString("glossary.no_results", comment: "")
    
    // MARK: - Position History
    static let historySubtitle = NSLocalizedString("history.subtitle", comment: "")
    static let historyEmptyTitle = NSLocalizedString("history.empty_title", comment: "")
    static let historyEmptySubtitle = NSLocalizedString("history.empty_subtitle", comment: "")
    static let historyYouChose = NSLocalizedString("history.you_chose", comment: "")
    static let historyFilterAll = NSLocalizedString("history.filter_all", comment: "")
    static let historyFilterCorrect = NSLocalizedString("history.filter_correct", comment: "")
    static let historyFilterIncorrect = NSLocalizedString("history.filter_incorrect", comment: "")
    static let historyCorrectWas = NSLocalizedString("history.correct_was", comment: "")
    
    // MARK: - Force Update
    static let forceUpdateTitle = NSLocalizedString("force_update.title", comment: "")
    static let forceUpdateSubtitle = NSLocalizedString("force_update.subtitle", comment: "")
    static let forceUpdateButton = NSLocalizedString("force_update.button", comment: "")
    
    // MARK: - Feedback (extra)
    static let feedbackWhyNotOthers = NSLocalizedString("feedback.why_not_others", comment: "")
    
    // MARK: - Table UI
    static let yourCards = NSLocalizedString("table.your_cards", comment: "")
    static let currentPot = NSLocalizedString("table.current_pot", comment: "")
    static let pot = NSLocalizedString("table.pot", comment: "")
    static let activePot = NSLocalizedString("table.active_pot", comment: "")
    static let you = NSLocalizedString("table.you", comment: "")
    
    // MARK: - Player Profile
    static let profileTitle = NSLocalizedString("profile.title", comment: "")
    static let profileLoading = NSLocalizedString("profile.loading", comment: "")
    static let profileErrorGeneric = NSLocalizedString("profile.error.generic", comment: "")
    static let profileRetry = NSLocalizedString("profile.retry", comment: "")
    static let profileEmptyTitle = NSLocalizedString("profile.empty.title", comment: "")
    static let profileEmptySubtitle = NSLocalizedString("profile.empty.subtitle", comment: "")
    static let profileEmptyButton = NSLocalizedString("profile.empty.button", comment: "")
    static let profileGoalTitle = NSLocalizedString("profile.goal.title", comment: "")
    static let profileSectionExperience = NSLocalizedString("profile.section.experience", comment: "")
    static let profileRowExperience = NSLocalizedString("profile.row.experience", comment: "")
    static let profileRowBankroll = NSLocalizedString("profile.row.bankroll", comment: "")
    static let profileSectionFormat = NSLocalizedString("profile.section.format", comment: "")
    static let profileRowFormat = NSLocalizedString("profile.row.format", comment: "")
    static let profileRowStyle = NSLocalizedString("profile.row.style", comment: "")
    static let profileSectionMental = NSLocalizedString("profile.section.mental", comment: "")
    static let profileRowFrustration = NSLocalizedString("profile.row.frustration", comment: "")
    static let profileRowHandReview = NSLocalizedString("profile.row.handReview", comment: "")
    static let profileSectionTraining = NSLocalizedString("profile.section.training", comment: "")
    static let profileRowPlan = NSLocalizedString("profile.row.plan", comment: "")
    static let profileRowAmbition = NSLocalizedString("profile.row.ambition", comment: "")
    static let profileValueUnknown = NSLocalizedString("profile.value.unknown", comment: "")
    static let profileEditTitle = NSLocalizedString("profile.edit.title", comment: "")
    static let profileEditSubtitle = NSLocalizedString("profile.edit.subtitle", comment: "")
    static let profileEditSave = NSLocalizedString("profile.edit.save", comment: "")
    
    // MARK: - Settings
    static let settingsTitle = NSLocalizedString("settings.title", comment: "")
    static let settingsSectionNotifications = NSLocalizedString("settings.section.notifications", comment: "")
    static let settingsNotificationsDailyTitle = NSLocalizedString("settings.notifications.daily.title", comment: "")
    static let settingsNotificationsDailySubtitle = NSLocalizedString("settings.notifications.daily.subtitle", comment: "")
    static let settingsNotificationsInactivityTitle = NSLocalizedString("settings.notifications.inactivity.title", comment: "")
    static let settingsNotificationsInactivitySubtitle = NSLocalizedString("settings.notifications.inactivity.subtitle", comment: "")
    static let settingsNotificationsSystemTitle = NSLocalizedString("settings.notifications.system.title", comment: "")
    static let settingsNotificationsSystemSubtitle = NSLocalizedString("settings.notifications.system.subtitle", comment: "")
    static let settingsSectionSupport = NSLocalizedString("settings.section.support", comment: "")
    static let settingsSupportRateTitle = NSLocalizedString("settings.support.rate.title", comment: "")
    static let settingsSupportRateSubtitle = NSLocalizedString("settings.support.rate.subtitle", comment: "")
    static let settingsSectionLegal = NSLocalizedString("settings.section.legal", comment: "")
    static let settingsLegalTermsTitle = NSLocalizedString("settings.legal.terms.title", comment: "")
    static let settingsLegalPrivacyTitle = NSLocalizedString("settings.legal.privacy.title", comment: "")
    static let settingsSectionAbout = NSLocalizedString("settings.section.about", comment: "")
    static func settingsAboutVersion(_ version: String, _ build: String) -> String {
        String(format: NSLocalizedString("settings.about.version", comment: ""), version, build)
    }
    static let settingsRateDialogTitle = NSLocalizedString("settings.rate.dialog.title", comment: "")
    static let settingsRateDialogSubtitle = NSLocalizedString("settings.rate.dialog.subtitle", comment: "")
    static let settingsRateDialogConfirm = NSLocalizedString("settings.rate.dialog.confirm", comment: "")
    static let settingsRateDialogLater = NSLocalizedString("settings.rate.dialog.later", comment: "")
    static let settingsRateDialogNever = NSLocalizedString("settings.rate.dialog.never", comment: "")
    
    // MARK: - Actions
    static let actionFold = NSLocalizedString("action.fold", comment: "")
    static let actionCall = NSLocalizedString("action.call", comment: "")
    static let actionRaise = NSLocalizedString("action.raise", comment: "")
    static let actionBet = NSLocalizedString("action.bet", comment: "")
    static let actionAllIn = NSLocalizedString("action.allin", comment: "")
    static let actionOpen = NSLocalizedString("action.open", comment: "")
    static let action3Bet = NSLocalizedString("action.3bet", comment: "")
    static let action4Bet = NSLocalizedString("action.4bet", comment: "")
    static let actionReRaise = NSLocalizedString("action.reraise", comment: "")
}
