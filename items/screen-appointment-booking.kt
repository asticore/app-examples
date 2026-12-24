import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun AppointmentBookingScreen(onConfirm: (String) -> Unit = {}) {
    val slots = listOf("9:00 AM", "10:30 AM", "1:00 PM", "3:15 PM")
    var selected by remember { mutableStateOf(slots.first()) }
    Column(Modifier.fillMaxSize().padding(20.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
        Text("Book appointment", style = MaterialTheme.typography.headlineSmall)
        Text("Thursday, May 14", color = MaterialTheme.colorScheme.onSurfaceVariant)
        slots.chunked(2).forEach { row ->
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                row.forEach { slot ->
                    FilterChip(selected = selected == slot, onClick = { selected = slot }, label = { Text(slot) }, modifier = Modifier.weight(1f))
                }
            }
        }
        Spacer(Modifier.weight(1f))
        Button(onClick = { onConfirm(selected) }, modifier = Modifier.fillMaxWidth().height(52.dp)) {
            Text("Confirm $selected")
        }
    }
}
