using System;
using System.Linq;

namespace AniimoTrainer.Trainer;

internal static class Program
{
    private static int Main(string[] args)
    {
        var dry = args.Contains("--dry");
        Console.WriteLine($"panel — {(dry ? "dry" : "live")}");

        if (!Memory.Find())
        {
            Console.Error.WriteLine("process not found. Start the game first.");
            return 2;
        }

        Panel.Run(dry);
        return 0;
    }
}
