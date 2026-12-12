package newFunc.redPacket.yuanBao
{
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class YuanBaoPanel extends CommonWindow
   {
      
      private var m_txtGoldCount:F_label;
      
      private var m_txtLeftCount:F_label;
      
      private var m_goldNum:int;
      
      private var m_leftCount:int;
      
      public function YuanBaoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtGoldCount = new F_label(m_mainView["fla_txtYuanBao"]);
         m_txtLeftCount = new F_label(m_mainView["fla_txtLeftCount"]);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         m_goldNum = param1;
         m_leftCount = param2;
         this.update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_txtGoldCount.text = m_goldNum;
         m_txtLeftCount.text = m_leftCount;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "RedPacket";
         mainViewClass = "YuanBao";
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

