using Godot;
using System;

public partial class Save : Node
{
	private const string filePath = "user://highscore.save";
	public void SaveHightScore(int MaxPoint)
	{
		using var file = FileAccess.Open(filePath,FileAccess.ModeFlags.Write);
		if (file == null)
		{
			return;
		}
		file.Store32((uint)MaxPoint);
	}
	public int Load()
	{
		if (!FileAccess.FileExists(filePath))
		{
			return 0;
		}
		using var file = FileAccess.Open(filePath,FileAccess.ModeFlags.Read);
		if (file == null)
		{
			return 0;
		}
		return (int)file.Get32();
	}
}
