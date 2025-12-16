import SwiftUI

struct TheoryView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 0) {
                HStack {
                    IconButton(systemName: "arrow.left", action:  {
                        dismiss()
                    }, accessibilityLabel: "Back to menu")
                    
                    Spacer()
                }
                .padding()
                
                Panel {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Eisenhower Matrix How to Prioritize Tasks")
                                .tileTitleStyle()
                            
                            Text("The Eisenhower Matrix is a time management method that helps you prioritize tasks by urgency and importance. It divides tasks into four quadrants to help you decide what to work on and what to delegate or eliminate.")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundStyle(AppColor.textSecondary)
                            
                            Divider()
                                .background(AppColor.gold500)
                            
                            TheorySection(
                                title: "DO NOW (Urgent & Important)",
                                content: "Tasks that require immediate attention and have serious consequences if not completed. These are crises, deadlines, and emergencies. Handle these first, but try to minimize them through better planning.",
                                color: AppColor.red500
                            )
                            
                            TheorySection(
                                title: "PLAN (Important, Not Urgent)",
                                content: "Tasks that contribute to long-term goals and personal growth. These include strategic planning, relationship building, learning, and health. Schedule time for these to prevent them from becoming urgent.",
                                color: AppColor.green500
                            )
                            
                            TheorySection(
                                title: "DELEGATE (Urgent, Not Important)",
                                content: "Tasks that need to be done soon but don't require your specific skills. These interruptions and some emails can be delegated to others. Learn to say no or ask for help.",
                                color: AppColor.yellow500
                            )
                            
                            TheorySection(
                                title: "DELETE (Not Urgent, Not Important)",
                                content: "Activities that don't contribute to your goals. These time-wasters and distractions should be eliminated or minimized. Examples include excessive social media and unnecessary meetings.",
                                color: AppColor.blue500
                            )
                            
                            Divider()
                                .background(AppColor.gold500)
                            
                            Text("You have 500 minutes in your Time Bank and 90 seconds to sort 25 tasks. Each task costs its duration in minutes. Penalties apply for poor placement:\n\n• DO NOW with tasks >60min: +20% penalty\n• DELEGATE with important tasks: +50% penalty\n• DELETE with important tasks: +100% penalty\n\nYour goal: maximize remaining time while sorting tasks correctly.")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundStyle(AppColor.textSecondary)
                            
                            Text("Use this matrix daily to:\n\n• Reduce stress by planning ahead\n• Focus on what truly matters\n• Avoid burnout from constant urgency\n• Increase productivity and goal achievement\n• Create better work-life balance\n\nThe key is spending more time in the PLAN quadrant to prevent tasks from becoming urgent.")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundStyle(AppColor.textSecondary)
                        }
                    }
                    .padding(.top, AppSpacing.lg)
                    .scrollIndicators(.hidden)
                }
                .padding()
                .overlay(alignment: .top) {
                    Text("Theory")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation()
                        .offset(y: -12)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct TheorySection: View {
    let title: String
    let content: String
    var color: Color?
    
    var body: some View {
        HStack(spacing: 8) {
            RoundedRectangle(cornerRadius: AppRadius.xs)
                .fill(color ?? AppColor.gold500)
                .frame(width: 130, height: 150)
                .overlay {
                    Text(title)
                        .font(.system(size: 18, weight: .heavy))
                        .foregroundStyle(AppColor.textPrimary)
                }
            
            Text(content)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(AppColor.textSecondary)
                .lineSpacing(2)
        }
    }
}

#Preview {
    NavigationStack {
        TheoryView()
    }
}

