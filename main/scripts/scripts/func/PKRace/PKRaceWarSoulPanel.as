package func.PKRace
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class PKRaceWarSoulPanel extends Sprite implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_soulList:Vector.<PKRaceWarSoulItem>;
      
      private var m_curTime:Number;
      
      private var m_deltaTime:Number;
      
      private var m_left:Boolean;
      
      public function PKRaceWarSoulPanel(param1:Boolean = false)
      {
         super();
         m_left = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_WarSoul_MC") as MovieClip;
         this.addChild(m_content);
         m_soulList = new Vector.<PKRaceWarSoulItem>();
         m_soulList.length = 3;
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            if(m_left)
            {
               if(_loc1_ == 1)
               {
                  m_soulList[_loc1_] = new PKRaceWarSoulItem(m_content["fla_mcSoulItem" + (_loc1_ + 1)],_loc1_ + 1);
               }
               else
               {
                  m_soulList[_loc1_] = new PKRaceWarSoulItem(m_content["fla_mcSoulItem" + (_loc1_ - 1)],_loc1_ - 1);
               }
            }
            else
            {
               m_soulList[_loc1_] = new PKRaceWarSoulItem(m_content["fla_mcSoulItem" + _loc1_],_loc1_);
            }
            _loc1_++;
         }
      }
      
      public function setSoul(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            m_soulList[_loc2_ + 1].setSoul(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function setEnable(param1:Boolean) : void
      {
         this.visible = param1;
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

