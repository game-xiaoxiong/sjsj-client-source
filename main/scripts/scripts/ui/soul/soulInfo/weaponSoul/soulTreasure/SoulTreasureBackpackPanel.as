package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import net.protocol.goods.Send;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasurePanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class SoulTreasureBackpackPanel extends F_displayPlugin
   {
      
      private static const NUM_OF_ONE_PAGE:int = 42;
      
      private var m_mcParent:MovieClip;
      
      private var m_kParent:SoulTreasurePanel;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_txtPage:F_label;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnSort:SimpleButton;
      
      private var m_btnUnlock:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_iPage:int;
      
      private var m_iMaxPage:int;
      
      private var m_iStatus:int;
      
      private var m_dicSelected:Dictionary;
      
      public function SoulTreasureBackpackPanel(param1:MovieClip, param2:SoulTreasurePanel)
      {
         super(param1);
         m_mcParent = param1;
         m_kParent = param2;
         m_iPage = 1;
         m_iMaxPage = 2;
         m_iStatus = 1;
         m_dicSelected = new Dictionary();
         initUI();
         registerEvent();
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
            m_vecItem.push(_loc1_);
            _loc1_.funClcik = OnGridClicked;
            _loc1_.protectClick = OnProtectClicked;
            _loc2_++;
         }
         m_txtPage = new F_label(m_mcParent["fla_textPage"]);
         m_btnNextPage = m_mcParent["fla_btnNextPage"];
         m_btnPrePage = m_mcParent["fla_btnPrePage"];
         m_btnSort = m_mcParent["fla_btnSort"];
         m_btnUnlock = m_mcParent["fla_btnUnlock"];
         m_tip = new F_itemTip(m_btnUnlock);
         m_tip.tipWidth = 200;
         m_tip.tipContent = "可解锁全部低于70级橙色异宝（不包含70级）";
      }
      
      private function registerEvent() : void
      {
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         m_btnSort.addEventListener("click",OnBtnSortCLicked);
         m_btnUnlock.addEventListener("click",OnBtnUnlockClicked);
      }
      
      public function Update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:F_GridPack = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 42)
         {
            _loc1_ = m_vecItem[_loc3_ - 1];
            _loc4_ = (m_iPage - 1) * 42 + _loc3_;
            if(_loc4_ > SoulTreasureControl.getInstance.maxCount)
            {
               _loc1_.lock = true;
            }
            else
            {
               _loc1_.lock = false;
            }
            _loc2_ = SoulTreasureControl.getInstance.getProp(_loc4_);
            _loc1_.addOrUpdateIcon(_loc2_,6,true);
            if(_loc2_ && m_iStatus == 2)
            {
               _loc1_.protect = _loc2_.treasureProtect;
            }
            else
            {
               _loc1_.protect = false;
               _loc1_.setUnSelectEffect();
            }
            if(_loc2_ && m_dicSelected[_loc2_.specId] == 1)
            {
               _loc1_.setSelectEffect();
            }
            else
            {
               _loc1_.setUnSelectEffect();
            }
            _loc3_++;
         }
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
         switch(m_iStatus - 1)
         {
            case 0:
               UpdateSearchStatus();
               break;
            case 1:
               UpdateSmeltStatus();
               break;
            case 2:
               UpdateMakeStatus();
         }
         this.m_btnUnlock.visible = m_iStatus == 2;
         if(m_iStatus == 2)
         {
            this.m_btnSort.x = 552;
         }
         else
         {
            this.m_btnSort.x = 482;
         }
      }
      
      public function SwatchStatus(param1:int) : void
      {
         m_iStatus = param1;
         Update();
      }
      
      private function UpdateSearchStatus() : void
      {
      }
      
      private function UpdateSmeltStatus() : void
      {
      }
      
      private function UpdateMakeStatus() : void
      {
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
      
      private function OnBtnUnlockClicked(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         for each(var _loc2_:String in SoulTreasureControl.getInstance.propDic)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc2_);
            if(_loc3_ && _loc3_.quality <= 5)
            {
               if(_loc3_.quality < 5)
               {
                  _loc3_.treasureProtect = false;
               }
               else if(_loc3_.treasureLevel < 7)
               {
                  _loc3_.treasureProtect = false;
               }
            }
         }
         Update();
         SoulTreasureControl.getInstance.clickUnLock = true;
      }
      
      private function OnBtnSortCLicked(param1:MouseEvent) : void
      {
         Send.sendSortPackage(6);
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         var _loc4_:int = (m_iPage - 1) * 42 + param1;
         var _loc3_:PropBaseData = SoulTreasureControl.getInstance.getProp(_loc4_);
         if(m_kParent.backpackType == 1)
         {
            if(_loc3_ && m_dicSelected[_loc3_.specId] != 1)
            {
               _loc3_.treasureProtect = !_loc3_.treasureProtect;
               m_vecItem[param1 - 1].protect = _loc3_.treasureProtect;
            }
         }
         else if(_loc3_)
         {
            if(m_iStatus == 2 && Boolean(_loc3_.treasureProtect))
            {
               return;
            }
            if(m_kParent.clickedProp(_loc3_) == true)
            {
               SetSelected(param1,_loc3_.specId);
            }
         }
      }
      
      private function SetSelected(param1:int, param2:String) : void
      {
         switch(m_iStatus - 2)
         {
            case 0:
               m_dicSelected[param2] = 1;
               m_vecItem[param1 - 1].setSelectEffect();
               break;
            case 1:
               m_dicSelected[param2] = 1;
               m_vecItem[param1 - 1].setSelectEffect();
               break;
            case 2:
               m_dicSelected[param2] = 1;
               m_vecItem[param1 - 1].setSelectEffect();
         }
      }
      
      public function SelectedByUid(param1:String) : void
      {
         var _loc4_:PropBaseData = GameData.g_goodsList.getItem(param1);
         if(!_loc4_)
         {
            return;
         }
         var _loc2_:int = _loc4_.index % 42;
         var _loc3_:int = (_loc4_.index - 1) / 42 + 1;
         if(_loc2_ < 1 || _loc2_ >= m_vecItem.length)
         {
            return;
         }
         if(m_vecItem[_loc2_ - 1] && m_iPage == _loc3_)
         {
            m_vecItem[_loc2_ - 1].setSelectEffect();
         }
         m_dicSelected[param1] = 1;
      }
      
      public function UnSelectedByUid(param1:String) : void
      {
         var _loc4_:PropBaseData = GameData.g_goodsList.getItem(param1);
         if(!_loc4_)
         {
            return;
         }
         var _loc2_:int = _loc4_.index % 42;
         var _loc3_:int = (_loc4_.index - 1) / 42 + 1;
         if(_loc2_ < 1 || _loc2_ >= m_vecItem.length)
         {
            return;
         }
         if(m_vecItem[_loc2_ - 1] && m_iPage == _loc3_)
         {
            m_vecItem[_loc2_ - 1].setUnSelectEffect();
         }
         delete m_dicSelected[param1];
      }
      
      private function OnProtectClicked(param1:int) : void
      {
         var _loc3_:int = (m_iPage - 1) * 42 + param1;
         var _loc2_:PropBaseData = SoulTreasureControl.getInstance.getProp(_loc3_);
         if(m_kParent.backpackType == 1)
         {
            if(_loc2_)
            {
               _loc2_.treasureProtect = false;
               m_vecItem[param1 - 1].protect = _loc2_.treasureProtect;
            }
         }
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

