package func.TurnWasteIntoTreasure
{
   import control.SoulChoice.SoulChoiceControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   
   public class TurnWasteBackpackPanel extends F_displayPlugin
   {
      
      private static const NUM_OF_ONE_PAGE:int = 42;
      
      private var m_mcParent:MovieClip;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnSort:SimpleButton;
      
      private var m_iPage:int;
      
      private var m_iMaxPage:int;
      
      private var m_selectGrid:int;
      
      private var m_iStatus:int;
      
      private var m_pd:PropBaseData;
      
      private var m_arr:Array;
      
      public function TurnWasteBackpackPanel(param1:MovieClip)
      {
         super(param1);
         m_mcParent = param1;
         m_iPage = 1;
         m_iMaxPage = 2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         m_vecItem = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 42)
         {
            _loc1_ = new F_GridPack(_loc2_,m_mcParent["fla_mcGrid" + _loc2_]);
            _loc1_.funClcik = OnGridClicked;
            m_vecItem.push(_loc1_);
            _loc1_.lock = false;
            _loc2_++;
         }
         m_txtPage = new F_label(m_mcParent["fla_textPage"]);
         m_btnNextPage = m_mcParent["fla_btnNextPage"];
         m_btnPrePage = m_mcParent["fla_btnPrePage"];
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         m_pd = GameData.g_goodsList.getItemsById(param2);
         if(m_pd.turnValueType != 4)
         {
            if(TurnWasteControl.getInstance().m_currentPage != 4)
            {
               if(m_pd.curHeapNum > 1)
               {
                  SoulChoiceControl.getInstance().OpenBatchUsePanel(m_pd,1);
               }
               else
               {
                  TurnWasteControl.getInstance().updateExchangeMaterial(m_pd);
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("该道具无法在经银通宝炉炼化");
            }
         }
         else if(TurnWasteControl.getInstance().m_currentPage == m_pd.turnValueType)
         {
            if(m_pd.curHeapNum > 1)
            {
               SoulChoiceControl.getInstance().OpenBatchUsePanel(m_pd,1);
            }
            else
            {
               TurnWasteControl.getInstance().updateExchangeMaterial(m_pd);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("经银通宝炉专用道具");
         }
         m_selectGrid = param1;
         refreshGridSelectEffect();
         Update();
      }
      
      public function refreshGridSelectEffect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 42)
         {
            m_vecItem[_loc1_ - 1].setUnSelectEffect();
            _loc1_++;
         }
         if(m_selectGrid > 0)
         {
            m_vecItem[m_selectGrid - 1].setSelectEffect();
         }
      }
      
      public function SwatchStatus(param1:int) : void
      {
         m_iStatus = param1;
         Update();
      }
      
      public function Update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:F_GridPack = null;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(TurnWasteControl.getInstance().m_currentPage == 4)
         {
            _loc5_ = TurnWasteControl.getInstance().propArr1;
         }
         else
         {
            _loc5_ = TurnWasteControl.getInstance().propArr;
         }
         m_iMaxPage = int(_loc5_.length / 42) + 1;
         _loc3_ = 1;
         while(_loc3_ <= 42)
         {
            _loc1_ = m_vecItem[_loc3_ - 1];
            _loc4_ = (m_iPage - 1) * 42 + _loc3_ - 1;
            _loc2_ = _loc5_[_loc4_];
            _loc1_.addOrUpdateIcon(_loc2_);
            _loc3_++;
         }
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
         refreshGridSelectEffect();
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         Update();
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < m_iMaxPage)
         {
            m_iPage = m_iPage + 1;
         }
         Update();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1 == false)
         {
            for each(var _loc2_:F_GridPack in m_vecItem)
            {
               _loc2_.StopQualityMovie();
            }
         }
      }
   }
}

