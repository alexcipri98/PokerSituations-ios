//
//  MistakesView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct MistakesView: View {
    @StateObject private var viewModel = MistakesViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                header
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                
                if viewModel.mistakes.isEmpty {
                    emptyState
                } else {
                    mistakesList
                    
                    Spacer()
                    
                    tipBanner
                        .padding(.horizontal, 20)
                        .padding(.bottom, 24)
                }
            }
        }
        .onAppear { viewModel.refresh() }
        .fullScreenCover(item: $viewModel.retrySituation) { situation in
            RetrySituationView(situation: situation)
        }
    }
    
    // MARK: - Header
    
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
                Text("REHACER ERRORES")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(Color(hex: "#E74C3C"))
                
                Text("SITUACIONES CRÍTICAS PENDIENTES")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
    }
    
    // MARK: - Mistakes List
    
    private var mistakesList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 12) {
                ForEach(viewModel.mistakes) { mistake in
                    MistakeRow(
                        mistake: mistake,
                        failCount: viewModel.failCount(for: mistake.situationID),
                        onRetry: { viewModel.retry(mistake) }
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
    
    // MARK: - Empty State
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 48))
                .foregroundColor(Color(hex: "#00C896").opacity(0.3))
            
            Text("¡Sin errores pendientes!")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white.opacity(0.5))
            
            Text("Has corregido todas tus situaciones falladas. ¡Sigue así!")
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
    
    // MARK: - Tip Banner
    
    private var tipBanner: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.system(size: 16))
                .foregroundColor(Color(hex: "#E74C3C").opacity(0.6))
            
            Text("LAS SITUACIONES QUE FALLAS REPETIDAMENTE APARECEN ARRIBA. REHACERLAS ES CLAVE PARA FIJAR CONCEPTOS GTO.")
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.5)
                .foregroundColor(.white.opacity(0.5))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(hex: "#E74C3C").opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color(hex: "#E74C3C").opacity(0.15), lineWidth: 1)
                )
        )
    }
}

// MARK: - Mistake Row

struct MistakeRow: View {
    let mistake: SituationResult
    let failCount: Int
    let onRetry: () -> Void
    
    var body: some View {
        Button(action: onRetry) {
            HStack(spacing: 14) {
                // Retry icon
                Image(systemName: "arrow.counterclockwise")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(hex: "#E74C3C"))
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(hex: "#E74C3C").opacity(0.12))
                    )
                
                // Info
                VStack(alignment: .leading, spacing: 3) {
                    Text("ID: \(mistake.situationID)")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                    
                    HStack(spacing: 6) {
                        Text(mistake.difficulty.rawValue)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.4))
                        
                        Text("•")
                            .foregroundColor(.white.opacity(0.2))
                        
                        Text(mistake.heroPosition.rawValue)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.4))
                        
                        if failCount > 1 {
                            Text("•")
                                .foregroundColor(.white.opacity(0.2))
                            
                            Text("×\(failCount) fallos")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color(hex: "#E74C3C").opacity(0.7))
                        }
                    }
                }
                
                Spacer()
                
                // Arrow
                Image(systemName: "arrow.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.04))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(Color(hex: "#E74C3C").opacity(0.15), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
