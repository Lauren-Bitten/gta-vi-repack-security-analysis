#event_simpleName=ProcessRollup2 event_platform=Win
| CommandLine=/system32[\\\/]drivers[\\\/]etc[\\\/]hosts\b/i
| table([@timestamp, ComputerName, aid, UserName, ImageFileName, CommandLine, TargetProcessId], limit=1000)
