import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun DashboardHomeScreen() {
    Scaffold(
        topBar = { TopAppBar(title = { Text("Good morning, Alex") }) },
        bottomBar = { AppBottomTabBar() }
    ) { pad ->
        LazyColumn(Modifier.fillMaxSize().padding(pad), contentPadding = PaddingValues(bottom = 24.dp)) {
            item { AppKpiGrid() }
            item { AppHeroBanner() }
        }
    }
}
