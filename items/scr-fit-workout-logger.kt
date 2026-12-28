package com.asticore.appexamples.fitness

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp

@Composable
fun ScrFitWorkoutLogger(onAction: () -> Unit = {}) {
    Surface(
        modifier = Modifier.fillMaxWidth(),
        color = MaterialTheme.colorScheme.background
    ) {
        Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            AssistChip(onClick = {}, label = { Text("SET 3 OF 4") })
            Text("Active Strength Set & Rest Timer Screen", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
            Text("Live gym logger recording weight, reps, RPE, and 90-second rest countdown.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Card(shape = RoundedCornerShape(16.dp), modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp)) {
                    Text("Trap-Bar Deadlift", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                    Text("275 lbs × 5 (+10 lb)", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.ExtraBold)
                    Spacer(Modifier.height(8.dp))
                Row(Modifier.fillMaxWidth().padding(vertical = 8.dp), horizontalArrangement = Arrangement.SpaceBetween) {
                    Text("Last Week", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text("265 lbs × 5", fontWeight = FontWeight.SemiBold)
                }
                HorizontalDivider()
                Row(Modifier.fillMaxWidth().padding(vertical = 8.dp), horizontalArrangement = Arrangement.SpaceBetween) {
                    Text("Volume", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text("6,840 lbs Total", fontWeight = FontWeight.SemiBold)
                }
                }
            }
            Button(onClick = onAction, modifier = Modifier.fillMaxWidth(), shape = RoundedCornerShape(12.dp)) {
                Text("Log Set & Start 90s")
            }
        }
    }
}
