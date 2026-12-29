import SwiftUI

/// Onboarding step 1: personal and employment details.
struct ProfileDetailsView: View {
    @Binding var details: ProfileDetails
    let onContinue: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Badge(text: "STEP 1 OF 6")
                ScreenTitle(text: "Your details")

                InputField(label: "Full name", prompt: "e.g. Alex Morgan", icon: "person.text.rectangle", isRequired: true, text: $details.fullName)
                    .textContentType(.name)
                InputField(label: "Employee ID", prompt: "e.g. EMP-84920", icon: "number", isRequired: true, text: $details.employeeID)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                InputField(label: "Department", prompt: "e.g. Distribution Engineering", icon: "building.2", text: $details.department)
                InputField(label: "Job role", prompt: "e.g. Lineworker Level 2", icon: "person.badge.key", text: $details.jobRole)
                    .textContentType(.jobTitle)
                genderPicker
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color("Theme/background"))
        .safeAreaInset(edge: .bottom, spacing: 0) {
            BottomBar {
                PrimaryButton(title: "Continue", icon: "arrow.right", action: onContinue)
                    .disabled(!details.isComplete)
                Button("Skip for now", action: onContinue)
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))
                    .frame(minHeight: 44)
            }
        }
        .navigationTitle("Profile Setup")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var genderPicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text("Gender")
                    .font(.headline)
                    .foregroundStyle(Color("Theme/textPrimary"))
                Spacer()
                Text("Optional")
                    .font(.footnote)
                    .foregroundStyle(Color("Theme/textSecondary"))
            }
            Picker("Gender", selection: $details.gender) {
                ForEach(ProfileDetails.Gender.allCases, id: \.self) { gender in
                    Text(gender.title).tag(Optional(gender))
                }
            }
            .pickerStyle(.segmented)
        }
    }
}

private extension ProfileDetails.Gender {
    var title: LocalizedStringKey {
        switch self {
        case .female: "Female"
        case .male: "Male"
        case .preferNotToSay: "Prefer not to say"
        }
    }
}

#Preview {
    @Previewable @State var details = ProfileDetails()
    NavigationStack {
        ProfileDetailsView(details: $details, onContinue: {})
    }
}
