//
//  GlossaryView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI
import Firebase

struct GlossaryEntry: Identifiable {
    let id = UUID()
    let term: String
    let definition: String
}

struct GlossaryView: View {
    @Environment(\.dismiss) private var dismiss
    let onViewComplete: ((LearningSection, TimeInterval) -> Void)?
    @State private var viewStartTime = Date()
    @State private var searchText: String = ""
    @State private var searchPerformed = false
    @State private var termsViewed = Set<String>()
    
    init(onViewComplete: ((LearningSection, TimeInterval) -> Void)? = nil) {
        self.onViewComplete = onViewComplete
    }
    
    private let entries: [GlossaryEntry] = [
        GlossaryEntry(term: NSLocalizedString("glossary.3bet", comment: ""), definition: NSLocalizedString("glossary.3bet.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.allin", comment: ""), definition: NSLocalizedString("glossary.allin.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.blinds", comment: ""), definition: NSLocalizedString("glossary.blinds.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.board", comment: ""), definition: NSLocalizedString("glossary.board.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.btn", comment: ""), definition: NSLocalizedString("glossary.btn.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.cbet", comment: ""), definition: NSLocalizedString("glossary.cbet.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.co", comment: ""), definition: NSLocalizedString("glossary.co.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.equity", comment: ""), definition: NSLocalizedString("glossary.equity.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.ev", comment: ""), definition: NSLocalizedString("glossary.ev.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.fold_equity", comment: ""), definition: NSLocalizedString("glossary.fold_equity.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.gto", comment: ""), definition: NSLocalizedString("glossary.gto.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.gutshot", comment: ""), definition: NSLocalizedString("glossary.gutshot.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.icm", comment: ""), definition: NSLocalizedString("glossary.icm.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.implied", comment: ""), definition: NSLocalizedString("glossary.implied.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.mp", comment: ""), definition: NSLocalizedString("glossary.mp.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.outs", comment: ""), definition: NSLocalizedString("glossary.outs.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.pot_odds", comment: ""), definition: NSLocalizedString("glossary.pot_odds.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.range", comment: ""), definition: NSLocalizedString("glossary.range.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.sb", comment: ""), definition: NSLocalizedString("glossary.sb.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.sizing", comment: ""), definition: NSLocalizedString("glossary.sizing.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.suited", comment: ""), definition: NSLocalizedString("glossary.suited.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.tight", comment: ""), definition: NSLocalizedString("glossary.tight.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.utg", comment: ""), definition: NSLocalizedString("glossary.utg.def", comment: "")),
        GlossaryEntry(term: NSLocalizedString("glossary.value_bet", comment: ""), definition: NSLocalizedString("glossary.value_bet.def", comment: ""))
    ]
    
    private var filteredEntries: [GlossaryEntry] {
        if searchText.isEmpty { 
            return entries 
        } else {
            return entries.filter {
                $0.term.localizedCaseInsensitiveContains(searchText) ||
                $0.definition.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    searchBar
                    
                    ForEach(filteredEntries) { entry in
                        GlossaryCard(
                            entry: entry,
                            onViewed: { term in
                                termsViewed.insert(term)
                                Analytics.logEvent("learning_glossary_term_viewed", parameters: [
                                    "term": term,
                                    "total_terms_viewed": termsViewed.count
                                ])
                            }
                        )
                    }
                    
                    if filteredEntries.isEmpty {
                        Text(L10n.glossaryNoResults)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.3))
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .onChange(of: searchText, initial: false) { oldValue, newValue in
            if !searchPerformed && !newValue.isEmpty {
                searchPerformed = true
                Analytics.logEvent("learning_glossary_search_performed", parameters: [
                    "search_term": newValue
                ])
            }
        }
        .onDisappear {
            let timeSpent = Date().timeIntervalSince(viewStartTime)
            onViewComplete?(.glossary, timeSpent)
            Analytics.logEvent("learning_glossary_view_duration", parameters: [
                "time_seconds": Int(timeSpent),
                "terms_viewed": termsViewed.count,
                "search_performed": searchPerformed,
                "total_terms_available": entries.count
            ])
        }
    }
    
    private var header: some View {
        HStack(spacing: 14) {
            Button(action: { dismiss() }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.08))
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(L10n.glossaryTitle)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text(L10n.glossarySubtitle)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
        .padding(.top, 8)
    }
    
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
            
            TextField(L10n.glossarySearch, text: $searchText)
                .font(.system(size: 15))
                .foregroundColor(.white)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
}

struct GlossaryCard: View {
    let entry: GlossaryEntry
    let onViewed: (String) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.term)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(Color(hex: "#E74C3C"))
            
            Text(entry.definition)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.7))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
        .onAppear {
            onViewed(entry.term)
        }
    }
}
