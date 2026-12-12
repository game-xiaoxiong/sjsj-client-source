package func.ThirteenHours.TimeTravelCorridor
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class TimeTravelBuff extends CommonWindow
   {
      
      private var m_buffVec:Vector.<BuffItem>;
      
      private var m_buffList:Array;
      
      private var m_btnSure:SimpleButton;
      
      public function TimeTravelBuff()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_buffVec = new Vector.<BuffItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_buffVec.push(new BuffItem(m_mainView["fla_mcBuff" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requsetSetBuff(TimeTravelCorridorControl.getInstance().m_buffIndex);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeTravelCorridor";
         mainViewClass = "SJ_TimeTravelCorridor_Buff";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_buffVec[_loc1_].update(m_buffList[_loc1_]);
            _loc1_++;
         }
      }
      
      public function setBuff(param1:int, param2:int, param3:int) : void
      {
         m_buffList = [param1,param2,param3];
         this.update();
      }
      
      public function updateSelectEff() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_buffVec[_loc1_].clearSelectEff();
            _loc1_++;
         }
      }
   }
}

