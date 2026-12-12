package func.tiangou.skyChange
{
   import cfg.Global;
   import control.TimeManage;
   import control.data.DataMapControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   import func.adventureContract.AdventureContractControl;
   import utils.DateManage;
   
   public class SkyChange
   {
      
      private static var m_skyFilter:Array = [new ColorMatrixFilter([0.35,0,0,0,0,0,0.45,0,0,0,0,0,0.6,0,0,0,0,0,1,0,0,0,0,0,1])];
      
      private static var m_skyFilter2:Array = [new ColorMatrixFilter([0.6,0,0,0,0,0,0.75,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1])];
      
      private var m_mainViewMc:MovieClip;
      
      private var m_adventureBgVec:Vector.<MovieClip>;
      
      private var m_kingdomBgVec:Vector.<MovieClip>;
      
      private var m_curType:int = -1;
      
      public function SkyChange()
      {
         super();
         m_kingdomBgVec = new Vector.<MovieClip>();
         m_adventureBgVec = new Vector.<MovieClip>();
         addCheck();
         this.addTick();
      }
      
      private function addCheck() : void
      {
         Global.g_LocalEvents.addEventListener("TIME_CHANGE",onTimeChange);
      }
      
      private function addTick() : void
      {
         TimeManage.getInstance().add(10000,resetSky);
      }
      
      private function onTimeChange(param1:LocalEvent) : void
      {
         this.resetSky();
      }
      
      private function resetSky() : void
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         if(_loc1_.hoursUTC <= 5 || _loc1_.hoursUTC >= 18)
         {
            curType = 1;
         }
         else
         {
            curType = 0;
         }
      }
      
      private function set curType(param1:int) : void
      {
         if(m_curType != param1)
         {
            m_curType = param1;
            resetMainView();
            resetKingdomBackGround();
            resetAdventureBackGround();
            DataMapControl.getInstance().changeMapLayerImage(m_curType == 0);
         }
         AdventureContractControl.getInstance().changeLayerImage(m_curType == 0);
      }
      
      private function resetMainView() : void
      {
         if(m_mainViewMc)
         {
            switch(m_curType - 1)
            {
               case 0:
                  m_mainViewMc.gotoAndStop(2);
                  break;
               case 1:
                  m_mainViewMc.gotoAndStop(3);
                  break;
               default:
                  m_mainViewMc.gotoAndStop(1);
            }
         }
      }
      
      private function resetKingdomBackGround() : void
      {
         for each(var _loc1_:MovieClip in m_kingdomBgVec)
         {
            switch(m_curType - 1)
            {
               case 0:
               case 1:
                  _loc1_.filters = m_skyFilter;
                  break;
               default:
                  _loc1_.filters = null;
            }
         }
      }
      
      private function resetAdventureBackGround() : void
      {
         for each(var _loc1_:MovieClip in m_adventureBgVec)
         {
            switch(m_curType - 1)
            {
               case 0:
               case 1:
                  _loc1_.filters = m_skyFilter2;
                  break;
               default:
                  _loc1_.filters = null;
            }
         }
      }
      
      public function pushMainViewBackGround(param1:MovieClip) : void
      {
         m_mainViewMc = param1;
         m_mainViewMc.stop();
         this.resetSky();
      }
      
      public function pushKingdomBackGround(param1:MovieClip) : void
      {
         m_kingdomBgVec.push(param1);
         this.resetKingdomBackGround();
      }
      
      public function pushAdventureBackGround(param1:MovieClip) : void
      {
         param1.stop();
         m_adventureBgVec.push(param1);
         this.resetAdventureBackGround();
      }
      
      public function AdventureBackGroundGotoStop(param1:int) : void
      {
         m_adventureBgVec[0].gotoAndStop(param1);
      }
      
      public function checkIsDay() : Boolean
      {
         return this.m_curType == 0;
      }
   }
}

