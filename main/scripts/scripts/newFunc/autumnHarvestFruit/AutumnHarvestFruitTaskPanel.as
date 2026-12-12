package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class AutumnHarvestFruitTaskPanel extends CommonWindow
   {
      
      private var m_page:int = 5;
      
      private var m_vecTask:Vector.<taskItem>;
      
      private var m_type:MovieClip;
      
      public function AutumnHarvestFruitTaskPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_type = m_mainView["fla_mcType"];
         m_type.gotoAndStop(1);
         m_vecTask = new Vector.<taskItem>();
         _loc1_ = 0;
         while(_loc1_ < m_page)
         {
            m_vecTask.push(new taskItem(m_mainView["fla_mcTask" + _loc1_]));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("AutumnHarvestFruitItemPanel") as MovieClip;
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
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:Object = null;
         var _loc2_:int = AutumnHarvestFruitControl.m_type;
         m_type.gotoAndStop(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < m_page)
         {
            _loc4_ = AutumnHarvestFruitControl.getInstance().m_taskArr[(_loc2_ - 1) * 5 + _loc3_];
            if(_loc4_)
            {
               _loc1_ = AutumnHarvestFruitControl.getInstance().getTaskCFG(_loc4_[0]);
            }
            m_vecTask[_loc3_].update(_loc4_,_loc1_);
            _loc3_++;
         }
      }
   }
}

