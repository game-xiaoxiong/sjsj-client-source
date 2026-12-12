package func.anniversary2.specialmall
{
   import control.mall.DiscountMallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   
   public class SpecialMall extends WindowPage
   {
      
      private var m_bagNumLabel:F_label;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_cur_pg:int = 1;
      
      private var m_max_pg:int = 1;
      
      private var m_itemList:Array;
      
      private var specialMallUI:SpecialMallUI;
      
      public function SpecialMall(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         if(m_content["fla_btnPrePage"] || m_content["fla_btnNextPage"])
         {
            m_prePageBtn = new F_button(m_content["fla_btnPrePage"]);
            m_nextPageBtn = new F_button(m_content["fla_btnNextPage"]);
            m_prePageBtn.addEventListener("click",onPrePageBtnClick);
            m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
            m_bagNumLabel = new F_label(m_content["fla_textPageNum"]);
            m_bagNumLabel.text = m_cur_pg + "  /  " + "1";
            m_nextPageBtn.visible = false;
            this.m_prePageBtn.visible = false;
            this.m_bagNumLabel.visible = false;
         }
         this.m_cur_pg = 1;
         m_itemList = [];
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            specialMallUI = new SpecialMallUI(m_content["fla_mcMall" + _loc1_] as MovieClip);
            m_itemList.push(specialMallUI);
            _loc1_++;
         }
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_content == null)
         {
            return;
         }
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 1;
         var _loc1_:Vector.<DiscountMallData> = MallDataControl.getInstance().getSeasonDiscountArr(_loc2_);
         _loc3_ = 1;
         while(_loc3_ <= 8)
         {
            (m_itemList[_loc3_ - 1] as SpecialMallUI).updateData((m_cur_pg - 1) * 8 + _loc3_);
            _loc3_++;
         }
         m_max_pg = (_loc1_.length - 1) / 8 + 1;
         m_bagNumLabel.text = m_cur_pg + "  /  " + m_max_pg;
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_cur_pg > 1)
         {
            m_cur_pg -= 1;
            update();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_cur_pg < m_max_pg)
         {
            m_cur_pg += 1;
            update();
         }
      }
   }
}

