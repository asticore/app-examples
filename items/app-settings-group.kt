import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun AppSettingsGroup() {
    var push by remember { mutableStateOf(true) }
    var digest by remember { mutableStateOf(false) }
    var biometrics by remember { mutableStateOf(true) }
    Column(Modifier.fillMaxWidth().padding(16.dp)) {
        listOf(
            Triple("Push notifications", push) { v: Boolean -> push = v },
            Triple("Weekly email digest", digest) { v: Boolean -> digest = v },
            Triple("Biometric unlock", biometrics) { v: Boolean -> biometrics = v }
        ).forEach { (label, checked, onChange) ->
            Row(Modifier.fillMaxWidth().padding(vertical = 8.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                Text(label, style = MaterialTheme.typography.bodyLarge)
                Switch(checked = checked, onCheckedChange = onChange)
            }
            HorizontalDivider()
        }
    }
}
