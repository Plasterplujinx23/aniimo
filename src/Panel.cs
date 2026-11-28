using System;

namespace AniimoTrainer.Trainer;

internal static class Panel
{
    internal static void Run(bool dry)
    {
        Console.WriteLine("1 resources  2 character  3 world  — pick a group");
        if (!dry) Console.WriteLine("hotkeys bound");
    }
}
