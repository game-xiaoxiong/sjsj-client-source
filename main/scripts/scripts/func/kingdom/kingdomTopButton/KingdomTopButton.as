package func.kingdom.kingdomTopButton
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.LuckyGP.LuckyGPControl;
   import func.explore.ExploreModule;
   import func.weddingSnow.WeddingSnowControl;
   import ui.commonComponent.CommonSubUI;
   import ui.exChange.ExChangeControl;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class KingdomTopButton extends CommonSubUI
   {
      
      private var m_resetBmp:ResetBitmap;
      
      private var m_bmpStr:String;
      
      private var m_mcTip:MovieClip;
      
      private var m_bmpHolder:MovieClip;
      
      public function KingdomTopButton(param1:String, param2:DisplayObjectContainer, param3:UIComponent, param4:int)
      {
         m_bmpStr = param1;
         super(param2,param3,param4);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         switch(m_uiIndex - 1)
         {
            case 0:
               break;
            case 3:
               if(LuckyGPControl.getInstance().checkShowEnable())
               {
                  this.visible = true;
                  break;
               }
               this.visible = false;
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:MovieClip = null;
         super.abs_initChildrenName();
         m_resetBmp = new ResetBitmap(m_bmpStr);
         m_mcTip = m_content["fla_mcTip"];
         m_bmpHolder = m_content["fla_mcBtnHolder"];
         m_bmpHolder.addChild(m_resetBmp);
         m_mcTip.visible = false;
         m_bmpHolder.buttonMode = true;
         m_bmpHolder.addEventListener("click",onMouseClick);
         m_bmpHolder.addEventListener("mouseOver",onMouseOver);
         m_bmpHolder.addEventListener("mouseOut",onMouseOut);
         m_bmpHolder.addEventListener("mouseDown",onMouseDown);
         m_bmpHolder.addEventListener("mouseUp",onMouseUp);
         if(m_uiIndex == 1)
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("KingdomTopPanel_New") as MovieClip;
            _loc1_.x = m_mcTip.x;
            _loc1_.y = m_mcTip.y;
            m_content.addChild(_loc1_);
         }
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_bmpHolder.filters = [ColorTool.YELLOW_GLOWFILTER];
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_bmpHolder.filters = null;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_bmpHolder.filters = null;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_bmpHolder.filters = [ColorTool.YELLOW_GLOWFILTER];
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         switch(m_uiIndex - 1)
         {
            case 0:
               ExploreModule.getInstance().openExplorePanel();
               break;
            case 1:
               ExChangeControl.getInstance().openSelectPanel(999);
               break;
            case 2:
               ExChangeControl.getInstance().openSelectPanel(0);
               break;
            case 3:
               LuckyGPControl.getInstance().openPanel();
               break;
            case 4:
               break;
            case 5:
               WeddingSnowControl.getInstance().openPanel(1);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomTopPanel";
         m_className = "KingdomTopPanel_Tip_Mc";
      }
   }
}

