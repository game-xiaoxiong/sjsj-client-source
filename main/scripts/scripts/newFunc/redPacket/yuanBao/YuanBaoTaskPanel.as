package newFunc.redPacket.yuanBao
{
   import ui.commonComponent.CommonWindow;
   
   public class YuanBaoTaskPanel extends CommonWindow
   {
      
      private var m_taskItemVec:Vector.<YuanBaoTaskItem>;
      
      public function YuanBaoTaskPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_taskItemVec = new Vector.<YuanBaoTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskItemVec.push(new YuanBaoTaskItem(m_mainView["fla_mcTask" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "RedPacket";
         mainViewClass = "YuanBao_Task";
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
   }
}

