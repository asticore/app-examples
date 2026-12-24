import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun ProductDetailScreen(onAddToCart: () -> Unit = {}) {
    Scaffold(
        bottomBar = {
            Surface(tonalElevation = 3.dp) {
                Row(Modifier.fillMaxWidth().padding(16.dp), horizontalArrangement = Arrangement.SpaceBetween) {
                    Column {
                        Text("Price", style = MaterialTheme.typography.labelSmall)
                        Text("$189.00", style = MaterialTheme.typography.titleLarge, color = MaterialTheme.colorScheme.primary)
                    }
                    Button(onClick = onAddToCart) { Text("Add to cart") }
                }
            }
        }
    ) { pad ->
        Column(Modifier.fillMaxSize().padding(pad).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Surface(Modifier.fillMaxWidth().height(260.dp), shape = RoundedCornerShape(20.dp), color = MaterialTheme.colorScheme.secondaryContainer) {}
            Text("Studio Headphones", style = MaterialTheme.typography.headlineSmall)
            Text("★ 4.9 · 128 verified reviews", color = MaterialTheme.colorScheme.onSurfaceVariant)
            Text("Balanced wireless sound with 36-hour battery life and adaptive noise cancellation.")
        }
    }
}
