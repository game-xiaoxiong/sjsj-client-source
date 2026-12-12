package func.anniversary.puzzle
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.protocol.anniversary.Send;
   import utils.ColorTool;
   
   public class AnniversaryOnePuzzle extends EventDispatcher
   {
      
      private static const RADIUS:int = 30;
      
      private var m_position:MovieClip;
      
      private var m_onePiece:MovieClip;
      
      private var m_shining:MovieClip;
      
      private var m_origionPosition:Point;
      
      private var m_index:int;
      
      public function AnniversaryOnePuzzle(param1:MovieClip, param2:MovieClip, param3:MovieClip, param4:int)
      {
         super();
         m_position = param2;
         m_onePiece = param1;
         m_shining = param3;
         m_shining.visible = false;
         m_shining.gotoAndStop(1);
         m_origionPosition = new Point(m_onePiece.x,m_onePiece.y);
         m_index = param4;
         m_position.visible = false;
         initName();
      }
      
      private function initName() : void
      {
         if(GameData.me.sex == 0)
         {
            this.m_position.gotoAndStop(1);
            this.m_onePiece.gotoAndStop(1);
         }
         else
         {
            this.m_position.gotoAndStop(2);
            this.m_onePiece.gotoAndStop(2);
         }
      }
      
      private function initListener() : void
      {
         m_onePiece.addEventListener("mouseDown",onMouseDown);
      }
      
      private function removeListener() : void
      {
         m_onePiece.removeEventListener("mouseDown",onMouseDown);
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_onePiece.parent.setChildIndex(m_onePiece,m_onePiece.parent.numChildren - 1);
         m_onePiece.startDrag();
         Global.g_Stage.addEventListener("mouseUp",onMouseUp);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_onePiece.stopDrag();
         Global.g_Stage.removeEventListener("mouseUp",onMouseUp);
         if(Math.pow(m_onePiece.x - m_position.x,2) + Math.pow(m_onePiece.y - m_position.y,2) < 30 * 30)
         {
            m_onePiece.x = m_position.x;
            m_onePiece.y = m_position.y;
            this.dispatchEvent(new Event("complete"));
            this.setToPosition();
         }
         else
         {
            resetPosition();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_onePiece.visible = false;
      }
      
      private function resetPosition() : void
      {
         m_onePiece.x = m_origionPosition.x;
         m_onePiece.y = m_origionPosition.y;
      }
      
      public function set status(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               m_onePiece.filters = ColorTool.FILTER_BLACK_COLOR;
               m_onePiece.visible = true;
               m_position.visible = false;
               break;
            case 1:
               initListener();
               resetPosition();
               m_onePiece.filters = [];
               m_onePiece.visible = true;
               m_position.visible = false;
               break;
            case 2:
               m_onePiece.filters = [];
               m_onePiece.visible = false;
               m_position.visible = true;
         }
      }
      
      public function setToPosition() : void
      {
         removeListener();
         m_onePiece.visible = false;
         this.m_position.visible = true;
         this.m_shining.visible = true;
         this.m_shining.gotoAndPlay(1);
         this.m_shining.addFrameScript(this.m_shining.totalFrames - 1,onShiningEnd);
      }
      
      private function onShiningEnd() : void
      {
         this.m_shining.visible = false;
         this.m_shining.gotoAndStop(1);
         this.m_shining.addFrameScript(this.m_shining.totalFrames - 1,null);
         Send.requestGetPuzzleRewardHandler(30033 + m_index);
      }
   }
}

