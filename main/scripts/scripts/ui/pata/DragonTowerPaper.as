package ui.pata
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.IProxyMsg;
   import control.prompt.PromptWindowControl;
   import flash.display.Bitmap;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.TitleWindowsWithProgress;
   import ui.base.UIFactory;
   
   public class DragonTowerPaper extends TitleWindowsWithProgress
   {
      
      private var m_bmp:Bitmap;
      
      private var m_txt:TextField;
      
      private var m_btn:SimpleButton;
      
      public function DragonTowerPaper()
      {
         super();
         title = "卧龙塔";
         loadSwf("dragonTower_newspaper");
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         m_bmp = UIFactory.getBitmap("NSJ_Pata_NewsPaper");
         m_bmp.x = 30;
         m_bmp.y = 40;
         addChild(m_bmp);
         m_btn = Global.g_ResourcesManager.getResForDisObj("NSJ_Pata_NowGoBtn") as SimpleButton;
         m_btn.x = 256;
         m_btn.y = 403;
         addChild(m_btn);
         m_btn.addEventListener("click",onActivityBtnClick);
      }
      
      public function onActivityBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(staticCFG.GameArea != 1)
         {
            _loc2_ = new PromptMsgCanCallBack("不要心急，退出副本再去哦！","提示",3,null);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         PopUpControl.removePopUp(this);
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 480;
         measuredWidth = 710;
      }
   }
}

