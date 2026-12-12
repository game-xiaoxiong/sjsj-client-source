package func.kingdom.childFunc
{
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.kingdom.PlayerKingdomControl;
   import newFunc.DrigBottle.DrigBottleControl;
   
   public class DrigBottleItem extends KingdomStuffItem
   {
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_index:int = 0;
      
      public function DrigBottleItem(param1:int)
      {
         super();
         m_index = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_content.visible = false;
         switch(m_index - 1)
         {
            case 0:
               m_content.x = 550;
               m_content.y = 110;
               break;
            case 1:
               m_content.x = 70;
               m_content.y = 220;
               break;
            case 2:
               m_content.x = 400;
               m_content.y = 70;
               break;
            case 3:
               m_content.x = 100;
               m_content.y = 70;
               break;
            case 4:
               m_content.x = 50;
               m_content.y = 350;
         }
         m_content.addEventListener("click",onBottleClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomStuff";
         m_mainViewClassName = "KingdomStuff_DrigBottle_Mc";
      }
      
      override protected function abs_update() : void
      {
         super.abs_update();
         switch(m_index - 1)
         {
            case 0:
               m_content.visible = PlayerKingdomControl.getInstance().state1 == 0;
               break;
            case 1:
               m_content.visible = PlayerKingdomControl.getInstance().state2 == 0;
               break;
            case 2:
               m_content.visible = PlayerKingdomControl.getInstance().state3 == 0;
               break;
            case 3:
               m_content.visible = PlayerKingdomControl.getInstance().state4 == 0;
               break;
            case 4:
               m_content.visible = PlayerKingdomControl.getInstance().state5 == 0;
         }
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = [];
         switch(m_index - 1)
         {
            case 0:
               _loc2_ = PlayerKingdomControl.getInstance().m_stateData1;
               break;
            case 1:
               _loc2_ = PlayerKingdomControl.getInstance().m_stateData2;
               break;
            case 2:
               _loc2_ = PlayerKingdomControl.getInstance().m_stateData3;
               break;
            case 3:
               _loc2_ = PlayerKingdomControl.getInstance().m_stateData4;
               break;
            case 4:
               _loc2_ = PlayerKingdomControl.getInstance().m_stateData5;
         }
         DrigBottleControl.getInstance().openPanel(2,m_index,_loc2_[3],_loc2_[4],_loc2_[5]);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
   }
}

