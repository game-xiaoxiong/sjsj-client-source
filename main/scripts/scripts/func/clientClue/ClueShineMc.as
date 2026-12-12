package func.clientClue
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class ClueShineMc extends CommonSubUI
   {
      
      private var m_mouseZoom:CommonMouseZoom;
      
      private var m_mcWa:MovieClip;
      
      public function ClueShineMc(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("FindYourSister_Chan") as MovieClip;
         m_mouseZoom = new CommonMouseZoom(m_content,_loc1_,false);
         m_mouseZoom.content.addEventListener("click",onMouseClick);
         m_mcWa = Global.g_ResourcesManager.getResForDisObj("FindYourSister_Wa") as MovieClip;
         m_mcWa.gotoAndStop(1);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _clueStep:int;
         var evt:MouseEvent = param1;
         var realRequest:* = function():void
         {
            Global.g_SceneManager.removeChildFromScene(m_mcWa,10);
            m_parentPanel.hide();
            ClientClueControl.getInstance().gameData.isWaed = true;
            ClientClueControl.getInstance().checkWaResult();
            m_mcWa.gotoAndStop(1);
            RewardBubbleControl.getInstance().addBitmapBubble("FindYourSister_Other11",1,new Point(m_content.x,m_content.y),new Point(206,491));
            if(m_content.parent)
            {
               m_content.parent.removeChild(m_content);
            }
         };
         var _funcData:ClientClueData = ClientClueControl.getInstance().funcData;
         var _clueId:int = int(_funcData.showClueStatus[_funcData.curIndex]["id"]);
         Global.g_SceneManager.addChildToScene(m_mcWa,10);
         m_mcWa.x = content.x;
         m_mcWa.y = content.y;
         m_mcWa.addFrameScript(m_mcWa.totalFrames - 1,realRequest);
         m_mcWa.gotoAndPlay(1);
         _clueStep = int(_funcData.showClueStatus[_funcData.curIndex]["step"]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "FindYourSister";
         m_className = "FindYourSister_Star";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

