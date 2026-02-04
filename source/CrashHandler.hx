import lime.app.Application;
import openfl.events.UncaughtErrorEvent;

using StringTools;

#if CRASH_HANDLER
import haxe.CallStack;
import haxe.io.Path;
import openfl.Lib;
import sys.FileSystem;
import sys.io.File;
#end

class CrashHandler
{
	static var prefix:String = 'Runker_';

	public static function onCrash(e:UncaughtErrorEvent):Void
	{
		#if CRASH_HANDLER
		var errMsg:String = "";
		var path:String = './crash';
		var callStack:Array<StackItem> = CallStack.exceptionStack(true);
		var dateNow:String = Date.now().toString();

		dateNow = dateNow.replace(" ", "_");
		dateNow = dateNow.replace(":", "'");

		#if debug
		path += '-debug';
		#end

		path += '/$prefix$dateNow.txt';

		errMsg += "Uncaught Error: " + e.error + "\n\n";

		for (stackItem in callStack)
		{
			switch (stackItem)
			{
				case FilePos(s, file, line, column):
					errMsg += file + ":" + line + " \n";
				default:
					Sys.println(stackItem);
			}
		}

		#if !debug
		errMsg += "\nPlease report this error";
		#end

		if (!FileSystem.exists("./crash/"))
			FileSystem.createDirectory("./crash/");

		File.saveContent(path, errMsg + "\n");

		Sys.println('\n\nCRASH:\n');
		Sys.println(errMsg);
		Sys.println("Crash dump saved in " + Path.normalize(path));

		Application.current.window.alert(errMsg, "Error!");
		Sys.exit(1);
		#end
	}
}
