//
//  14_User_Input_And_Forms.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 04/02/26.
//

import SwiftUI

/// A view that demonstrates how to handle user input and create forms in
/// SwiftUI.
///
/// This file provides a comprehensive overview of the various controls used
/// to capture user input, including `TextField`, `Button`, `Toggle`, `Picker`,
/// `Stepper`, `Slider`, and `ProgressView`. It also shows how to use `Form`
/// to group these controls into a cohesive user interface.
///
/// ## Topics
///
/// ### Text Input
/// - ``TextFieldExamples``
/// - ``TextFieldStylesExample``
/// - ``FocusExample``
///
/// ### Buttons and Toggles
/// - ``ButtonExamples``
/// - ``ToogleExamples``
///
/// ### Pickers and Steppers
/// - ``PickerExamples``
/// - ``StepperExample``
///
/// ### Sliders and Progress Indicators
/// - ``SliderProgressExample``
///
/// ### Forms
/// - ``FormExample``
/// - ``FormValidation``
///
struct _4_User_Input_And_Forms: View {
    var body: some View {
        FormValidation()
    }
}

#Preview {
    _4_User_Input_And_Forms()
}


/// A view that demonstrates the various ways to use `TextField` and
/// `TextEditor`.
struct TextFieldExamples: View {
    /// The user's email address.
    @State private var email = ""
    /// The user's password.
    @State private var password = ""
    /// The user's name.
    @State private var name = ""
    /// The user's biography.
    @State private var bio = ""
    /// An amount of money.
    @State private var amount: Double = 0
    
    var body: some View {
        Form {
            // Basic text field
            TextField("Name", text: $name)
            
            // With prompt
            TextField("Email", text: $email, prompt: Text("you@example.com"))
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
            
            // Secure field for passwords
            SecureField("Password", text: $password)
                .textContentType(.password)
            
            // Text field with format
            TextField("Amount", value: $amount, format: .currency(code: "USD"))
                .keyboardType(.decimalPad)
            
            // Multiline with axis
            TextField("Bio", text: $bio, axis: .vertical)
                .lineLimit(3...6)
            
            // TextEditor for long text
            TextEditor(text: $bio)
                .frame(height: 100)
        }
    }
}


/// A view that demonstrates the different styles of `TextField`.
struct TextFieldStylesExample: View {
    /// The text in the text field.
    @State private var text = ""
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Automatic", text: $text)
                .textFieldStyle(.automatic)
            
            TextField("Plain", text: $text)
                .textFieldStyle(.plain)
            
            TextField("Rounded Border", text: $text)
                .textFieldStyle(.roundedBorder)
            
            // Custom style
            TextField("Custom", text: $text)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.blue, lineWidth: 1)
                )
        }
        .padding()
    }
}


/// A view that demonstrates how to manage focus between `TextField`s.
struct FocusExample: View {
    /// An enumeration of the focusable fields.
    enum Field {
        case username, password
    }
    
    /// The user's username.
    @State private var username = ""
    /// The user's password.
    @State private var password = ""
    /// The currently focused field.
    @FocusState private var focusedField: Field?
    
    var body: some View {
        Form {
            TextField("username", text: $username)
                .focused($focusedField, equals: .username)
                .submitLabel(.next)
                .onSubmit {
                    focusedField = .password
                }
            
            SecureField("Password", text: $password)
                .focused($focusedField, equals: .password)
                .submitLabel(.done)
                .onSubmit {
                     focusedField = nil
                    login()
                }
            
            Button("Login") {
                if username.isEmpty {
                    focusedField = .username
                } else if password.isEmpty {
                    focusedField = .password
                } else {
                    login()
                }
            }
        }
        .onAppear {
            focusedField = .username
        }
    }
    
    /// A placeholder for a login function.
    func login() {
            print("Logging in...")
        }
}

/// A view that demonstrates the various ways to use `Button`.
struct ButtonExamples: View {
    /// A counter that is incremented by the buttons.
    @State private var counter = 0
    
    var body: some View {
        VStack(spacing: 20) {
            // Basic button
            Button("Tap Me") {
                counter += 1
            }
            
            // Button with label
            Button {
                counter += 1
            } label: {
                HStack {
                    Image(systemName: "plus")
                    Text("Add")
                }
            }
            
            // Button styles
            Button("Bordered") { }.buttonStyle(.bordered)
            
            Button("Bordered Prominent") { }.buttonStyle(.borderedProminent)
            
            Button("Borderless") { }.buttonStyle(.borderless)
            
            // Button with role
            Button("Delete", role: .destructive) {}
            
            Button("Cancel", role: .cancel) { }
            
            // Tinted button
            Button("Bordered Prominent") { }.buttonStyle(.borderedProminent).tint(.purple)
            
            // Disabled button
            Button("Disabled") {}
                .disabled(true)
            
            Text("Count: \(counter)")
        }
    }
}


/// A view that demonstrates the various ways to use `Toggle`.
struct ToogleExamples: View {
    /// A boolean that is controlled by the toggles.
    @State private var isOn = false
    /// A boolean that indicates whether Wi-Fi is enabled.
    @State private var wifiEnabled = true
    /// A boolean that indicates whether Bluetooth is enabled.
    @State private var bluetoothEnabled = false
    
    var body: some View {
        Form {
            // Basic toggle
            Toggle("Enable Feature", isOn: $isOn)
            
            // Toggle with custom label
            Toggle(isOn: $wifiEnabled) {
                HStack {
                    Image(systemName: "wifi")
                    Text("Wi-Fi")
                }
            }
            
            // Toggle styles
            Toggle("Switch Style", isOn: $isOn)
                .toggleStyle(.switch)
            
            Toggle("Button Style", isOn: $isOn)
                .toggleStyle(.button)
            
            // Custom tint
            Toggle("Custom Tint", isOn: $isOn)
                .tint(.purple)
        }
    }
}


/// A view that demonstrates the various ways to use `Picker` and `DatePicker`.
struct PickerExamples: View {
    /// The currently selected color.
    @State private var selectedColor = "Red"
    /// The currently selected number.
    @State private var selectedNumber = 1
    /// The currently selected date.
    @State private var selectedDate = Date()
    
    /// The available colors.
    let colors = ["Red", "Green", "Blue", "Yellow"]
    
    var body: some View {
        Form {
            // Default picker
            Picker("Color", selection: $selectedColor) {
                ForEach(colors, id: \.self) { color in
                    Text(color).tag(color)
                }
            }
            
            // Segmented picker
            Picker("Number", selection: $selectedNumber) {
                ForEach(1...5, id: \.self) { number in
                    Text("\(number)").tag(number)
                }
            }
            .pickerStyle(.segmented)
            
            // Wheel picker
                        Picker("Wheel", selection: $selectedColor) {
                            ForEach(colors, id: \.self) { color in
                                Text(color).tag(color)
                            }
                        }
                        .pickerStyle(.wheel)
            
            // Menu picker
                        Picker("Menu", selection: $selectedColor) {
                            ForEach(colors, id: \.self) { color in
                                Text(color).tag(color)
                            }
                        }
                        .pickerStyle(.menu)
            
            
            // Date picker
            DatePicker("Date", selection: $selectedDate)
            
            DatePicker("Date Only", selection: $selectedDate, displayedComponents: .date)
            
            DatePicker("Date Only", selection: $selectedDate, displayedComponents: .hourAndMinute)
            
            // Date picker styles
            DatePicker("Graphical", selection: $selectedDate)
                .datePickerStyle(.graphical)
            
            DatePicker("Wheel", selection: $selectedDate)
                .datePickerStyle(.wheel)
            
            DatePicker("Compact", selection: $selectedDate)
                .datePickerStyle(.compact)
        }
    }
}


/// A view that demonstrates the various ways to use `Stepper`.
struct StepperExample: View {
    /// The current quantity.
    @State private var quantity = 1
    /// The current value.
    @State private var value = 0.0
    
    var body: some View {
        Form {
            // Basic Stepper
            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...100)
            
            // Stepper with step
            Stepper("Value: \(value, specifier: "%.1f")", value: $value, in: 0...100, step: 0.5)
            
            
            // Stepper with custom label
            Stepper {
                HStack {
                    Text("Items: ")
                    Spacer()
                    Text("\(quantity)")
                        .foregroundStyle(.blue)
                }
            } onIncrement: {
                quantity += 1
            } onDecrement: {
                quantity -= 1
            }
        }
    }
}


/// A view that demonstrates the various ways to use `Slider` and
/// `ProgressView`.
struct SliderProgressExample: View {
    /// The current value of the slider.
    @State private var value = 50.0
    /// The current progress of the progress view.
    @State private var progress = 0.0
    /// A boolean that indicates whether the progress view is loading.
    @State private var isLoading = false
    
    var body: some View {
        VStack(spacing: 30) {
            // Basic slider
            Slider(value: $value, in: 0...50)
            
            // Slider with step
            Slider(value: $value, in: 0...50, step: 10)
            
            // Slider with labels
            Slider(value: $value, in: 0...100) {
                Text("Value")
            } minimumValueLabel: {
                Text("0")
            } maximumValueLabel: {
                Text("100")
            }
            
            Text("Value: \(Int(value))")
            
            Divider()
            
            // Determinate progress
            ProgressView(value: progress, total: 100)
            
            // With label
            ProgressView("Downloading", value: progress, total: 100)
            
            Button("Simulate Progress") {
                Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { timer in
                    progress += 1
                    if progress >= 100 {
                        timer.invalidate()
                    }
                }
            }
            
            Divider()
            
            // Indeterminate progress (spinner)
            if isLoading {
                ProgressView()
                    .progressViewStyle(.circular)
                
                ProgressView("Loading...")
            }
            
            Button(isLoading ? "Stop": "Start Loading") {
                isLoading.toggle()
            }
        }.padding()
    }
}



/// A view that demonstrates how to use `Form` to group user input controls.
struct FormExample: View {
    /// The user's email address.
    @State private var email = ""
    /// The user's username.
    @State private var username = ""
    /// The user's password.
    @State private var password = ""
    /// A boolean that indicates whether notifications are enabled.
    @State private var notifications = true
    /// The notification frequency.
    @State private var frequency = "Daily"
    /// The volume level.
    @State private var volume = 50.0
    /// The user's birth date.
    @State private var date = Date()
    
    /// The available notification frequencies.
    let frequencies = ["Daily", "Weekly", "Monthly"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Account") {
                    TextField("username", text: $username)
                    TextField("Email", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                    SecureField("Password", text: $password)
                }
                
                Section("Preferences") {
                    Toggle("Enable Notifications", isOn: $notifications)
                    
                    Picker("Frequency", selection: $frequency) {
                        ForEach(frequencies, id: \.self) { freq in
                            Text(freq).tag(freq)
                        }
                    }
                    
                    DatePicker("Birthday", selection: $date, displayedComponents: .date)
                }
                
                Section {
                    Slider(value: $volume, in: 0...100) {
                        Text("Volume")
                    }
                    
                    Text("Volumne: \(Int(volume))%")
                } header: {
                    Text("Audio")
                } footer: {
                    Text("Adjust the volume level for notifications.")
                }
                
                Section {
                    Button("Save Changes") {
                        saveChanges()
                    }
                    
                    Button("Delete Account", role: .destructive) {
                        deleteAccount()
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
    
    /// A placeholder for a function that saves the changes.
    func saveChanges() { }
    /// A placeholder for a function that deletes the account.
    func deleteAccount() { }
}


/// A view that demonstrates how to perform form validation.
struct FormValidation: View {
    /// The user's email address.
    @State private var email = ""
    /// The user's confirmed password.
    @State private var confirmPassword = ""
    /// The user's password.
    @State private var password = ""
    
    /// A boolean that indicates whether the email address is valid.
    var isEmailValid: Bool {
        email.contains("@") && email.contains(".")
    }
    
    /// A boolean that indicates whether the password is valid.
    var isPasswordValid: Bool {
        password.count >= 8
    }
    
    /// A boolean that indicates whether the passwords match.
    var doPasswordMatch: Bool {
        password == confirmPassword && !password.isEmpty
    }
    
    /// A boolean that indicates whether the form is valid.
    var isFormValid: Bool {
        isEmailValid && isPasswordValid && doPasswordMatch
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Email", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                
                if !email.isEmpty && !isEmailValid {
                    Text("Please enter a valid email")
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            
            Section {
                SecureField("Password", text: $password)
                
                if !password.isEmpty && !isPasswordValid {
                    Text("Password must be at least 8 characters")
                        .foregroundStyle(.red)
                        .font(.caption)
                }
                
                SecureField("Confirm Password", text: $confirmPassword)
                
                if !confirmPassword.isEmpty && !doPasswordMatch {
                    Text("Passwords don't match")
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            
            Section {
                Button("Create Account") {
                    createAccount()
                }.disabled(!isFormValid)
            }
        }
    }
    
    /// A placeholder for a function that creates an account.
    func createAccount() { }
}
