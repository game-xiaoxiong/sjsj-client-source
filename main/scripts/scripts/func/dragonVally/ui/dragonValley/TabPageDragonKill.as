package func.dragonVally.ui.dragonValley
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.dragonVally.DragonVallyModule;
   import ui.adventure.AdventureMapContorl;
   import uiComponent.window.WindowPage;
   
   public class TabPageDragonKill extends WindowPage
   {
      
      private var m_dragonPointVec:Vector.<DragonPointUI> = new Vector.<DragonPointUI>();
      
      private var m_txtEggCount:TextField;
      
      private var m_txtOpenTime:TextField;
      
      public function TabPageDragonKill(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         super.initName();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_dragonPointVec.push(new DragonPointUI(m_content["fla_sosPoint" + _loc1_],_loc1_));
            m_dragonPointVec[_loc1_ - 1].updateFlag();
            _loc1_++;
         }
         m_txtEggCount = m_content["fla_txtEggCount"];
         m_txtOpenTime = m_content["fla_textOpenTime"];
      }
      
      override public function addInit() : void
      {
         super.addInit();
         m_txtOpenTime.text = AdventureMapContorl.getInstance().getActivityTimeDesc(205324);
         TimeManage.getInstance().add(60000,updatePassPoint);
      }
      
      private function updatePassPoint() : void
      {
         m_dragonPointVec[3].updateFlag();
      }
      
      override public function removeInit() : void
      {
         super.removeInit();
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         super.refresh(param1);
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            m_dragonPointVec[_loc2_ - 1].updateFlag();
            _loc2_++;
         }
         m_txtEggCount.text = "x" + DragonVallyModule.getInstance().getEggCount();
      }
   }
}

