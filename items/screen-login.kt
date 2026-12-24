import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp

@Composable
fun LoginScreen(onLogin: () -> Unit = {}, onForgot: () -> Unit = {}) {
    var email by remember { mutableStateOf("") }
    var pass by remember { mutableStateOf("") }
    Scaffold { pad ->
        Column(Modifier.fillMaxSize().padding(pad).padding(24.dp), verticalArrangement = Arrangement.Center) {
            Text("Sign in", style = MaterialTheme.typography.headlineLarge)
            Text("Welcome back to your workspace.", color = MaterialTheme.colorScheme.onSurfaceVariant)
            Spacer(Modifier.height(24.dp))
            OutlinedTextField(email, { email = it }, label = { Text("Email address") }, modifier = Modifier.fillMaxWidth())
            Spacer(Modifier.height(12.dp))
            OutlinedTextField(pass, { pass = it }, label = { Text("Password") }, visualTransformation = PasswordVisualTransformation(), modifier = Modifier.fillMaxWidth())
            TextButton(onClick = onForgot) { Text("Forgot password?") }
            Spacer(Modifier.height(8.dp))
            Button(onClick = onLogin, modifier = Modifier.fillMaxWidth().height(52.dp)) { Text("Continue") }
        }
    }
}
