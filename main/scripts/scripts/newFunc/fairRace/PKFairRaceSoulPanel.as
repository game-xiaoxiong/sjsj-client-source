package newFunc.fairRace
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class PKFairRaceSoulPanel extends Sprite implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_soulList:Vector.<PKFairRaceSoulItem>;
      
      private var m_curTime:Number;
      
      private var m_deltaTime:Number;
      
      private var m_left:Boolean;
      
      public function PKFairRaceSoulPanel(param1:Boolean = false)
      {
         super();
         m_left = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_FiarRaceSoul_Mc") as MovieClip;
         this.addChild(m_content);
         m_soulList = new Vector.<PKFairRaceSoulItem>();
         m_soulList.length = 3;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(m_left)
            {
               m_soulList[_loc1_] = new PKFairRaceSoulItem(m_content["fla_mcSoulItem" + (2 - _loc1_)],2 - _loc1_,1);
            }
            else
            {
               m_soulList[_loc1_] = new PKFairRaceSoulItem(m_content["fla_mcSoulItem" + (_loc1_ + 1)],_loc1_ + 1,0);
            }
            _loc1_++;
         }
      }
      
      public function setSoul(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            m_soulList[_loc3_].setSoul(param1[_loc3_],param2[_loc3_]);
            _loc3_++;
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

