import SwiftUI
import UIKit

struct HomeView: View {
    @ObservedObject private var data = RegionData.shared

    private let displayOptions = ["D","A","CH","F"]
    private let idMap = ["D":"de","A":"at","CH":"ch","F":"fr"]

    @State private var selectedDisplay = "D"
    @State private var codeInput       = ""
    @State private var showSuccess     = false
    @State private var showError       = false
    @State private var errorMessage    = ""

    var body: some View {
        VStack(spacing:16) {
            Spacer()
            VStack(alignment:.leading, spacing:4) {
                Text("Kennzeichen gefunden?")
                    .font(.title2).bold()
                Text("Wähle das Land und gib den Regionencode ein, dann Speichern.")
                    .font(.subheadline).foregroundColor(.secondary)
            }.padding(.horizontal)

            if showError {
                Text(errorMessage)
                    .font(.subheadline)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            // Input
            HStack(spacing:0){
                Menu {
                    ForEach(displayOptions, id:\.self){ d in
                        Button(d){ selectedDisplay = d; resetFeedback() }
                    }
                } label: {
                    Text(selectedDisplay)
                        .font(.headline)
                        .frame(width:60,height:50)
                        .background(Color.blue)
                        .foregroundColor(.white)
                }
                TextField("KENNZEICHEN", text:$codeInput,onCommit:saveCode)
                    .autocapitalization(.allCharacters)
                    .font(.system(size:20,weight:.semibold,design:.monospaced))
                    .padding(.horizontal,12)
                    .frame(height:50)
                    .background(Color(.systemGray6))
            }
            .clipShape(RoundedRectangle(cornerRadius:8))
            .overlay(RoundedRectangle(cornerRadius:8)
                .stroke(showSuccess ? Color.green : (showError ? Color.red : Color.clear),
                        lineWidth:3))
            .padding(.horizontal)

            Button("Speichern", action: saveCode)
                .font(.headline)
                .frame(maxWidth:.infinity)
                .frame(height:44)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)
                .padding(.horizontal)

            Spacer()
        }
        .padding(.vertical)
        .onTapGesture{ hideKeyboard() }
    }

    private func saveCode() {
        let code = codeInput.trimmingCharacters(in:.whitespacesAndNewlines).uppercased()
        guard !code.isEmpty else { return triggerError("Bitte gib ein Kennzeichen ein.") }
        guard let cid = idMap[selectedDisplay],
              let country = data.allCountries.first(where:{ $0.id==cid })
        else { return triggerError("Falsches Land.") }

        if country.regions.map(\.code).contains(code) {
            data.log(code: code)   // <-- hier verwenden wir die neue Methode
            triggerSuccess()
            codeInput = ""
        } else {
            triggerError("Ungültiges Kennzeichen für \(selectedDisplay).")
        }
    }

    private func triggerSuccess() {
        showError = false
        withAnimation{ showSuccess = true }
        DispatchQueue.main.asyncAfter(deadline:.now()+2){
            withAnimation{ showSuccess = false }
        }
    }
    private func triggerError(_ msg:String){
        showSuccess = false
        errorMessage = msg
        withAnimation{ showError = true }
        DispatchQueue.main.asyncAfter(deadline:.now()+2){
            withAnimation{ showError = false }
        }
    }
    private func resetFeedback(){ showSuccess = false; showError = false }
    private func hideKeyboard(){ UIApplication.shared.sendAction(
        #selector(UIResponder.resignFirstResponder), to:nil, from:nil, for:nil ) }
}
