package streuth.browser;
import javafx.application.Platform;
import javafx.scene.control.*;
import javafx.scene.web.WebView;
import java.nio.file.*;
import java.lang.reflect.*;
import java.util.concurrent.*;
import runtime.STSession;
import org.w3c.dom.*;
import org.w3c.dom.html.*;
import org.w3c.dom.events.*;
public class Demo {
 static STreuthBrowserApp app; static BrowserOutputPane out; static BrowserEditorPane ed; static STSession s; static Path src=Path.of("home/STreuthWorkspace/src").toAbsolutePath(), file;
 static Object field(Object a,String k){try{var f=a.getClass().getDeclaredField(k); f.setAccessible(true); return f.get(a);}catch(Exception e){throw new RuntimeException(e);}}
 static Object call(Object a,String k,Object... args){try{for(var m:a.getClass().getDeclaredMethods()){if(!m.getName().equals(k)||m.getParameterCount()!=args.length)continue; m.setAccessible(true); try{return m.invoke(a,args);}catch(IllegalArgumentException ex){}} throw new NoSuchMethodException(k);}catch(Exception e){throw new RuntimeException(e);}}
 static <T>T fx(Callable<T> f)throws Exception{var t=new FutureTask<>(f);Platform.runLater(t);return t.get(18,TimeUnit.SECONDS);}
 static void until(Callable<Boolean> f)throws Exception{for(int i=0;i<180;i++){if(fx(f))return;Thread.sleep(40);}throw new IllegalStateException("timeout "+fx(()->((Label)field(app,"statusBar")).getText()));}
 static void setup()throws Exception{Platform.startup(()->{});fx(()->{app=new STreuthBrowserApp();call(app,"toolbar",new javafx.stage.Stage());call(app,"mainSplitPane");out=(BrowserOutputPane)field(app,"outputPane");ed=(BrowserEditorPane)field(app,"editorPane");s=(STSession)field(app,"session");s.events.subscribe(e->{boolean command=(boolean)((ThreadLocal<?>)field(app,"replCommandOutput")).get();Platform.runLater(()->call(app,"onEvent",e,command));});s.debug.setCommandSource(()->(String)call(app,"nextDebuggerCommand"));out.setHtmlActionHandler(a->call(app,"handleHtmlAction",a));return null;});}
 static void open(String rel)throws Exception{if(file!=null)fx(()->call(app,"saveCurrentFile"));file=src.resolve(rel);Path manifest=file.resolveSibling(".streuth-workset.st");fx(()->call(app,"openFile",file,false,Files.exists(manifest)?manifest:null));}
 static void demo(String id,String code)throws Exception{var dir=src.resolve(id);Files.createDirectories(dir);Files.writeString(dir.resolve("Main.st"),code+"\n");open(id+"/Main.st");}
 static void edit(String code)throws Exception{fx(()->{ed.replaceTextAndMoveCaret(code,0);return null;});}
 static String text(String name){return ((TextArea)field(out,name)).getText();}
 static void run(boolean debug)throws Exception{fx(()->call(app,"runCurrentFile",debug));if(!debug)idle();}
 static void idle()throws Exception{until(()->((BrowserRunLifecycle)field(app,"runLifecycle")).isIdle());Thread.sleep(160);}
 static void cmd(String v)throws Exception{fx(()->{((TextArea)field(out,"consoleInput")).setText(v);call(out,"submitConsoleInput");return null;});Thread.sleep(260);}
 static void log(String tag)throws Exception{System.out.println(tag+"\n"+fx(()->{String t=text("consoleOutput");return t.substring(Math.max(0,t.length()-410))+"\nOUT: "+text("programOutput");}));}
 static void bp(int n)throws Exception{fx(()->call(app,"toggleBreakpoint",file,n));}
 static void pause()throws Exception{until(()->(boolean)call(app,"isDebuggerWaiting"));System.out.println("PAUSE "+fx(()->((Label)field(app,"statusBar")).getText()));}
 static void at(int n)throws Exception{pause();if(s.debug.currentPromptPosition().line()!=n){cmd("c");pause();}if(s.debug.currentPromptPosition().line()!=n)throw new Exception("wrong line");}
 static WebView web(){return (WebView)field(field(out,"htmlApplicationPane"),"webView");}
 static String body(){var d=web().getEngine().getDocument();return d==null?"":d.getElementsByTagName("body").item(0).getTextContent().strip();}
 static void submit(String val)throws Exception{fx(()->{Document d=web().getEngine().getDocument();((HTMLInputElement)d.getElementById("visitor-name")).setValue(val);var b=d.getElementsByTagName("button").item(0);var e=((DocumentEvent)d).createEvent("MouseEvent");((org.w3c.dom.events.MouseEvent)e).initMouseEvent("click",true,true,null,1,0,0,0,0,false,false,false,false,(short)0,null);((EventTarget)b).dispatchEvent(e);return null;});}
 public static void main(String[] a){try{setup();demoAll(a[0]);System.exit(0);}catch(Throwable e){e.printStackTrace();System.exit(1);}}
 static void cmdAfterRun()throws Exception{run(false);cmd("hot asList");cmd("hot asList join: \", \"");cmd("mode");cmd("hot asList");cmd("mode");log("list display");}
 static void demoAll(String group)throws Exception{
 if(group.equals("all")||group.equals("early")){
 open("01_hello_messages/Main.st");run(false);log("v0");fx(()->{out.showMarkdown(file.resolveSibling("README.md"),Files.readString(file.resolveSibling("README.md")));call(app,"setPresentationLayout",true,BrowserOutputPane.PresentationPreview.MARKDOWN);return null;});edit(Files.readString(file).replace("\"STreuth\"","\"Ada\""));run(false);System.out.println("present after run "+fx(()->out.isPresentationMode()));fx(()->call(app,"setPresentationLayout",false));for(String c:new String[]{"subject","answer","answer + 1","answer"})cmd(c);log("v1");
 demo("two","let word := \"Koan\"\nlet n := 2 + 1\n(word repeat: n) println");bp(3);run(true);at(3);cmd("p n");cmd("c");idle();log("v2");
 demo("three","let label := [ number |\n number > 5\n then: [ \"large\" ]\n else: [ \"small\" ]\n]");run(false);for(int n:new int[]{9,3,5})cmd("label value: "+n);log("v3");}
 if(group.equals("all")||group.equals("mid")){
 String count="let numbers := {10, 20, 12}\nlet total := 0\nnumbers each: [ _ |\n    total: total + 1\n]\ntotal println";demo("four",count);run(false);log("v4 count");edit(count.replace("_ |","number |").replace("+ 1","+ number"));bp(4);run(true);at(4);for(int i=0;i<3;i++){if(i>0)pause();cmd("p number");cmd("p total");log("visit"+i);cmd("c");}idle();log("sum");
 String q="let readings := {17, 21, 24, 31}\nlet hot := readings filter: [ temperature | temperature > ";demo("five",q+"30 ]");for(int n:new int[]{30,31,20}){edit(q+n+" ]");run(false);cmd("hot "+(n==30?"isOne":n==31?"isNone":"isMany"));if(n==30)cmd("hot one");cmd("hot asList");log("v5 "+n);}
 open("projects/koans/12b_list_chain/Main.st");run(false);until(()->body().contains("NOT YET"));System.out.println("v6 "+fx(()->body()));edit(Files.readString(file).replace("numbers map:","(selected asList) map:"));run(false);until(()->body().contains("PASSED"));System.out.println("v6 "+fx(()->body()));}
 if(group.equals("all")||group.equals("late")){
 demo("listcheck","let hot := {17, 21, 24, 31} filter: [ n | n > 20 ]");cmdAfterRun();
 var seven=src.resolve("seven");Files.createDirectories(seven);Files.writeString(seven.resolve(".streuth-workset.st"),"let Workset := {\"Main.st\"}");

 demo("seven","let AnswerSource := Object derive: \"AnswerSource\"\nAnswerSource define: [\n field base of: Number := 40\n method answer [self base + 2]\n]\nlet first := AnswerSource new\nlet second := AnswerSource new");run(false);for(String c:new String[]{"first answer","second answer","second base: 5","first answer","second answer"})cmd(c);log("v7");fx(()->{call(app,"setObjectBrowserVisible",true);var sym=field(app,"symbolPane");Object scope=field(sym,"scope");call(sym,"setScope",Enum.valueOf((Class)scope.getClass(),"WORKSET"));var objects=(ListView<tooling.STSymbol>)field(sym,"objectBrowser");var target=objects.getItems().stream().filter(x->x.name().equals("AnswerSource")).findFirst().orElseThrow();objects.getSelectionModel().select(target);System.out.println("Methods list "+((ListView<tooling.STSymbol>)field(sym,"methodBrowser")).getItems().stream().map(x->x.name()).toList());System.out.println(((TabPane)field(sym,"tabs")).getTabs().stream().map(Tab::getText).toList());return null;});
 open("03_guarded_visitor/Main.st");bp(20);bp(37);run(true);at(20);cmd("p colour");bp(20);log("v8a");cmd("c");at(37);cmd("p string");bp(37);cmd("c");idle();log("v8b");
 String html="let document := HTML new: \"hello-html\"\ndocument body: [\n div: [ text: \"Hello, STreuth.\" ]\n]\nlet rendered := document render\nHTMLViewer show: rendered";demo("nine",html);fx(()->call(app,"setPresentationLayout",true,BrowserOutputPane.PresentationPreview.HTML));run(false);until(()->body().equals("Hello, STreuth."));edit(html.replace("Hello, STreuth.","<STreuth & friends>"));run(false);until(()->body().equals("<STreuth & friends>"));System.out.println("v9 "+fx(()->{var hp=field(out,"htmlApplicationPane");((ToggleButton)field(hp,"sourceMode")).fire();String raw=((TextArea)field(hp,"htmlSource")).getText();((ToggleButton)field(hp,"renderedMode")).fire();return body()+" SOURCE "+raw;}));fx(()->call(app,"setPresentationLayout",false));
 open("09_html_actions_and_forms/Main.st");fx(()->call(app,"setDebugDataLevel",debug.config.DebugDataLevel.FULL));bp(65);run(true);pause();cmd("c");idle();until(()->body().contains("Say hello"));submit("Ada");at(65);fx(()->{var t=(TableView<BrowserOutputPane.StackRow>)field(out,"stackTable");var row=t.getItems().stream().filter(r->r.runtimeFrame()!=null&&r.runtimeFrame().label().contains("handleAction:")).findFirst().orElseThrow();t.getSelectionModel().select(row);((Button)field(out,"evaluateFrameButton")).fire();return null;});cmd("action fields at: \"visitor-name\"");log("v10 frame");bp(65);cmd("c");idle();until(()->body().contains("Hello, Ada!"));System.out.println(fx(()->body()));submit("Lin");until(()->body().contains("Hello, Lin!"));System.out.println(fx(()->body()));}
 }
}
