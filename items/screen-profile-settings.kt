import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun ProfileSettingsScreen() {
    Scaffold(topBar = { AppTopBar(title = "Profile") }) { pad ->
        Column(Modifier.fillMaxSize().padding(pad)) {
            Column(Modifier.fillMaxWidth().padding(20.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                Surface(Modifier.size(72.dp), shape = CircleShape, color = MaterialTheme.colorScheme.primary) {}
                Spacer(Modifier.height(10.dp))
                Text("Alex Rivera", style = MaterialTheme.typography.titleLarge)
                Text("alex@example.com", color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            AppSettingsGroup()
        }
    }
}
