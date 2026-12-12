package func.clientClue
{
   import animation.motion.MotionObjectPool;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import utils.easing.TweenUtil;
   
   public class FindYourSisterItem extends CommonSubUI
   {
      
      private var m_gameData:FindSisterData;
      
      private var m_resetBmp:ResetBitmap = new ResetBitmap();
      
      private var m_isRight:Boolean;
      
      public function FindYourSisterItem()
      {
         var _loc1_:MovieClip = null;
         _loc1_ = new MovieClip();
         (_loc1_ as MovieClip).addChild(m_resetBmp);
         _loc1_.buttonMode = true;
         m_parentPanel = ClientClueControl.getInstance().panel;
         super(_loc1_,m_parentPanel,0);
      }
      
      public function resetBitmap(param1:String) : void
      {
         m_resetBmp.getBitmapDataByStr(param1);
      }
      
      public function set isRight(param1:Boolean) : void
      {
         m_isRight = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_gameData = ClientClueControl.getInstance().gameData;
         (m_content as MovieClip).addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         switch(m_isRight)
         {
            case true:
               PromptControl.getInstance().autoDestroyText("Bingo!");
               TweenUtil.tweenTo(m_content,0.5,{
                  "alpha":0,
                  "onComplete":recycleThis
               });
               m_gameData.findCnt++;
               if(ClientClueControl.getInstance().checkFindAll())
               {
                  m_parentPanel.hide();
                  ClientClueControl.getInstance().checkResult();
               }
               break;
            case false:
               TweenUtil.tweenTo(m_content,0.5,{
                  "alpha":0,
                  "onComplete":recycleThis
               });
               PromptControl.getInstance().autoDestroyTextAtMousePosition("错了哦，时间减2");
               m_gameData.minusTime(2);
         }
      }
      
      private function recycleThis(param1:*) : void
      {
         if(m_content.parent)
         {
            m_content.parent.removeChild(m_content);
         }
         MotionObjectPool.recycleObject(this);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

