package ui.regist
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.FileReference;
   import uiComponent.window.F_window;
   
   public class PanelSaveAccount extends F_window
   {
      
      private var m_btnSave:SimpleButton;
      
      private var m_btnNotSave:SimpleButton;
      
      private var m_acc:String;
      
      private var m_pwd:String;
      
      private var m_mail:String;
      
      public function PanelSaveAccount(param1:String, param2:String, param3:String)
      {
         m_acc = param1;
         m_pwd = param2;
         m_mail = param3;
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["Regist_Res"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_btnSave.removeEventListener("click",onSave);
         m_btnNotSave.removeEventListener("click",onNotSave);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Regist_Save") as MovieClip;
         m_btnSave = m_mainView["fla_btnSave"] as SimpleButton;
         m_btnNotSave = m_mainView["fla_btnNotSave"] as SimpleButton;
         m_btnSave.addEventListener("click",onSave);
         m_btnNotSave.addEventListener("click",onNotSave);
         super.createChildren();
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         this.hide();
         var _loc2_:FileReference = new FileReference();
         _loc2_.addEventListener("cancel",operateHandler);
         _loc2_.addEventListener("open",operateHandler);
         _loc2_.addEventListener("complete",operateHandler);
         var _loc4_:String = "账号：" + m_acc + "\n" + "密码：" + m_pwd + "\n" + "QQ或者邮箱：" + m_mail;
         var _loc3_:String = "【神将世界】" + m_acc + ".txt";
         _loc2_.save(_loc4_,_loc3_);
      }
      
      private function onNotSave(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function operateHandler(param1:Event) : void
      {
      }
   }
}

