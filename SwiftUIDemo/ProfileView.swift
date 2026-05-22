import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(spacing: 16) {
            // Default avatar using a system image
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .foregroundStyle(.secondary)
                .clipShape(Circle())
                .overlay(
                    Circle().stroke(.quaternary, lineWidth: 1)
                )
                .shadow(radius: 4)

            // Default name text
            Text("John Appleseed")
                .font(.title2).bold()
                .accessibilityIdentifier("profile_name_label")

            Spacer()
        }
        .padding()
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { ProfileView() }
}
