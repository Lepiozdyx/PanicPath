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
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                ZStack {
                    Text("THEORY")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation1()
                }
                .padding(.top, 20)
                
                ScrollView {
                    Panel {
                        VStack(alignment: .leading, spacing: 20) {
                            TheorySection(
                                title: "What is the Eisenhower Matrix?",
                                content: "The Eisenhower Matrix is a time management method that helps you prioritize tasks by urgency and importance. It divides tasks into four quadrants to help you decide what to work on and what to delegate or eliminate."
                            )
                            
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
                            
                            TheorySection(
                                title: "Game Rules",
                                content: "You have 500 minutes in your Time Bank and 90 seconds to sort 25 tasks. Each task costs its duration in minutes. Penalties apply for poor placement:\n\n• DO NOW with tasks >60min: +20% penalty\n• DELEGATE with important tasks: +50% penalty\n• DELETE with important tasks: +100% penalty\n\nYour goal: maximize remaining time while sorting tasks correctly."
                            )
                            
                            TheorySection(
                                title: "Real-Life Application",
                                content: "Use this matrix daily to:\n\n• Reduce stress by planning ahead\n• Focus on what truly matters\n• Avoid burnout from constant urgency\n• Increase productivity and goal achievement\n• Create better work-life balance\n\nThe key is spending more time in the PLAN quadrant to prevent tasks from becoming urgent."
                            )
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 32)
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
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                if let color = color {
                    Circle()
                        .fill(color)
                        .frame(width: 12, height: 12)
                }
                
                Text(title)
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppColor.textPrimary)
            }
            
            Text(content)
                .font(.system(size: 14, weight: .regular, design: .rounded))
                .foregroundStyle(AppColor.textSecondary)
                .lineSpacing(4)
        }
    }
}

#Preview {
    NavigationStack {
        TheoryView()
    }
}

