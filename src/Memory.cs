using System.Diagnostics;

namespace AniimoTrainer.Trainer;

internal static class Memory
{
    internal static bool Find() => Process.GetProcessesByName("aniimo").Length > 0;
}
