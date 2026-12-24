import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun CartCheckoutScreen(onCheckout: () -> Unit = {}) {
    Scaffold(
        bottomBar = {
            Surface(tonalElevation = 4.dp) {
                Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                        Text("Total", style = MaterialTheme.typography.titleMedium)
                        Text("$318.00", style = MaterialTheme.typography.titleLarge, color = MaterialTheme.colorScheme.primary)
                    }
                    Button(onClick = onCheckout, modifier = Modifier.fillMaxWidth().height(50.dp)) { Text("Checkout") }
                }
            }
        }
    ) { pad ->
        Column(Modifier.fillMaxSize().padding(pad).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text("Your bag (2)", style = MaterialTheme.typography.headlineSmall)
            ListItem(headlineContent = { Text("Studio Headphones") }, trailingContent = { Text("$189") })
            HorizontalDivider()
            ListItem(headlineContent = { Text("Field Watch") }, trailingContent = { Text("$129") })
        }
    }
}
