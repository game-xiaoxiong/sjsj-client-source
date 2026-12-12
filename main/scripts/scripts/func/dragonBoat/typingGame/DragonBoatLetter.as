package func.dragonBoat.typingGame
{
   import control.SJKeyCode;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   
   public class DragonBoatLetter
   {
      
      public static const FILTER_RED_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      public var m_code:int;
      
      public var letter:String;
      
      private var m_y:int;
      
      private var m_letterMc:MovieClip;
      
      private var m_xOffset:int;
      
      private var m_yOffset:int;
      
      public function DragonBoatLetter(param1:String, param2:MovieClip, param3:int, param4:int)
      {
         super();
         letter = param1;
         m_code = SJKeyCode.GetCodeFromString(param1);
         m_letterMc = param2;
         m_xOffset = param3;
         m_yOffset = param4;
         m_letterMc.visible = false;
         m_letterMc.gotoAndStop(1);
         m_y = -1;
         m_letterMc.x = m_xOffset;
         m_letterMc.y = m_y + m_yOffset;
         m_letterMc.addFrameScript(m_letterMc.totalFrames - 1,onEnd);
      }
      
      public function get letterMC() : MovieClip
      {
         return m_letterMc;
      }
      
      public function get code() : int
      {
         return m_code;
      }
      
      public function set y(param1:int) : void
      {
         if(m_y != param1)
         {
            if(param1 == -1 && m_y != -1)
            {
               m_letterMc.visible = false;
            }
            else
            {
               if(param1 == -2)
               {
                  m_y = param1;
                  m_letterMc.gotoAndPlay(1);
                  return;
               }
               if(param1 != -1 && m_y == -1)
               {
                  m_letterMc.visible = true;
               }
            }
            m_y = param1;
            m_letterMc.y = m_y + m_yOffset;
            if(m_y < 320)
            {
               m_letterMc.filters = FILTER_RED_COLOR;
               m_letterMc.alpha = 0.6;
            }
            else
            {
               m_letterMc.filters = null;
               m_letterMc.alpha = 1;
            }
         }
      }
      
      public function get y() : int
      {
         return m_y;
      }
      
      private function onEnd() : void
      {
         m_letterMc.gotoAndStop(1);
         y = -1;
      }
   }
}

