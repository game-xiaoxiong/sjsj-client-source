package func.secretShop.ui
{
   import control.DelayManage;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SecretShopTalk extends CommonSubUI
   {
      
      private var m_txtTalk:TextField;
      
      public function SecretShopTalk(param1:DisplayObjectContainer, param2:UIComponent)
      {
         super(param1,param2,0);
         m_txtTalk = m_content["fla_txtTalk"];
         m_content.visible = false;
      }
      
      public function justTalk(param1:String) : void
      {
         DelayManage.getInstance().removeFunc(stopTalk);
         m_content.visible = true;
         m_txtTalk.text = param1;
         DelayManage.getInstance().doDelay(2000,stopTalk);
      }
      
      private function stopTalk() : void
      {
         m_content.visible = false;
      }
   }
}

