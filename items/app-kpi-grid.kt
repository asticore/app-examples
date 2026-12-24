import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun AppKpiGrid() {
    val metrics = listOf(
        Triple("Revenue", "$24.8k", "+12%"),
        Triple("Orders", "1,284", "+8%"),
        Triple("Active", "4.9k", "+19%"),
        Triple("Retention", "94%", "+2%")
    )
    Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        metrics.chunked(2).forEach { row ->
            Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                row.forEach { (label, value, delta) ->
                    Surface(Modifier.weight(1f), shape = RoundedCornerShape(14.dp), tonalElevation = 2.dp) {
                        Column(Modifier.padding(14.dp)) {
                            Text(label, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Text(value, style = MaterialTheme.typography.headlineSmall)
                            Text(delta, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary)
                        }
                    }
                }
            }
        }
    }
}
