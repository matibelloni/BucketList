import MapKit
import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    @State private var locationToDelete: Location?
    @State private var showingDeleteConfirmation = false
    private let generator = UINotificationFeedbackGenerator()
    
    let startPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 56, longitude: -3),
            span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
        )
    )
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            if viewModel.isUnlocked {
                MapReader { proxy in
                    Map(initialPosition: startPosition) {
                        ForEach(viewModel.locations) { location in
                            Annotation(location.name, coordinate: location.coordinate) {
                                Image(systemName: "star.circle")
                                    .resizable()
                                    .foregroundStyle(.red)
                                    .frame(width: 35, height: 35)
                                    .background(.white)
                                    .clipShape(.circle)
                                    .contextMenu {
                                        Button("Edit"){
                                            viewModel.selectedPlace = location
                                        }
                                        Button("Delete"){
                                            locationToDelete = location
                                            showingDeleteConfirmation = true
                                        }
                                    }
                            }
                        }
                    }
                    .mapStyle(viewModel.mapMode.mapStyle)
                    .onTapGesture { position in
                        if let coordinate = proxy.convert(position, from: .local) {
                            withAnimation {
                                viewModel.addLocation(at: coordinate)
                            }
                            generator.notificationOccurred(.success)
                        }
                    }
                    .sheet(item: $viewModel.selectedPlace) { place in
                        EditView(location: place) {
                            viewModel.update(location: $0)
                        }
                    }
                    .confirmationDialog("Are you sure you want to delete this location?", isPresented: $showingDeleteConfirmation){
                        Button("Delete", role: .destructive){
                            if let locationToDelete {
                                viewModel.deleteLocation(locationToDelete)
                                generator.notificationOccurred(.error)
                            }
                        }
                        Button("Cancel", role: .cancel){}
                    }
                }
                
                Menu {
                    Button("Standard") { viewModel.mapMode = .standard }
                    Button("Hybrid") { viewModel.mapMode = .hybrid }
                } label: {
                    Image(systemName: "map")
                        .font(.system(size: 20, weight: .medium))
                        .padding(14)
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                        .shadow(radius: 1)
                    
                }
                .padding(.top, 50)
                .padding(.trailing, 15)
            } else {
                Color.clear
                    .onAppear {
                        viewModel.authenticate()
                    }
            }
        }
        .alert("Authentication Error", isPresented: $viewModel.showingAuthError) {
            Button("OK") { }
        } message: {
            Text(viewModel.authErrorMessage)
        }
    }
}

#Preview {
    ContentView()
}
