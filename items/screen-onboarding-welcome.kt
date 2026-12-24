import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp

@Composable
fun WelcomeOnboardingScreen(onGetStarted: () -> Unit = {}, onSignIn: () -> Unit = {}) {
    Scaffold { pad ->
        Column(
            Modifier.fillMaxSize().padding(pad).padding(24.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.SpaceBetween
        ) {
            Spacer(Modifier.height(12.dp))
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(14.dp)) {
                Surface(Modifier.size(160.dp), shape = RoundedCornerShape(36.dp), color = MaterialTheme.colorScheme.primaryContainer) {}
                Text("Welcome aboard", style = MaterialTheme.typography.headlineMedium)
                Text("Track projects, organize tasks, and collaborate seamlessly on mobile.", textAlign = TextAlign.Center, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Column(Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Button(onClick = onGetStarted, modifier = Modifier.fillMaxWidth().height(52.dp)) { Text("Get started") }
                TextButton(onClick = onSignIn, modifier = Modifier.fillMaxWidth()) { Text("I already have an account") }
            }
        }
    }
}
