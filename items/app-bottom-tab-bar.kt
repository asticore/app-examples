import androidx.compose.material3.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.runtime.*

@Composable
fun AppBottomTabBar() {
    var selected by remember { mutableIntStateOf(0) }
    val items = listOf(
        "Home" to Icons.Filled.Home,
        "Shop" to Icons.Filled.ShoppingBag,
        "Saved" to Icons.Filled.Favorite,
        "Profile" to Icons.Filled.Person
    )
    NavigationBar {
        items.forEachIndexed { index, (label, icon) ->
            NavigationBarItem(
                selected = selected == index,
                onClick = { selected = index },
                icon = { Icon(icon, contentDescription = label) },
                label = { Text(label) }
            )
        }
    }
}
