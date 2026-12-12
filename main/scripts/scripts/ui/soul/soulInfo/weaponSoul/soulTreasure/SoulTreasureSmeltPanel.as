package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasurePanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   
   public class SoulTreasureSmeltPanel extends F_displayPlugin
   {
      
      private var m_mcMainView:MovieClip;
      
      private var m_kParent:SoulTreasurePanel;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_btnAddItem:SimpleButton;
      
      private var m_btnSmeltItem:SimpleButton;
      
      private var m_btnProtected:F_button;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtSmeltValue:F_label;
      
      private var m_dicMaterial:Dictionary;
      
      private var m_dicSmeltFlag:Dictionary;
      
      private var m_alert:Boolean;
      
      public function SoulTreasureSmeltPanel(param1:MovieClip, param2:SoulTreasurePanel)
      {
         super(param1);
         m_mcMainView = param1;
         m_kParent = param2;
         m_dicMaterial = new Dictionary();
         m_dicSmeltFlag = new Dictionary();
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         m_vecItem = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = new F_GridPack(_loc2_,m_mcMainView["fla_mcItem" + _loc2_]);
            m_vecItem.push(_loc1_);
            _loc1_.lock = false;
            _loc1_.funClcik = OnGridClicked;
            _loc2_++;
         }
         m_btnAddItem = m_mcMainView["fla_btnAddItem"];
         m_btnSmeltItem = m_mcMainView["fla_btnSmeltItem"];
         m_btnProtected = new F_button(m_mcMainView["fla_btnProtected"]);
         m_mcProgress = m_mcMainView["fla_mcProgress"]["fla_mcStep"];
         m_mcProgress.gotoAndStop(1);
         m_txtSmeltValue = new F_label(m_mcMainView["fla_textSmeltValue"]);
      }
      
      private function RegisterEvent() : void
      {
         m_btnAddItem.addEventListener("click",OnBtnAddItem);
         m_btnSmeltItem.addEventListener("click",OnBtnSmeltItemClicked);
         m_btnProtected.addEventListener("click",OnBtnProtectedClicked);
      }
      
      public function Update() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = GameData.g_goodsList.getItem(m_dicMaterial[_loc2_]);
            m_vecItem[_loc2_ - 1].addOrUpdateIcon(_loc1_,6,true);
            _loc2_++;
         }
         m_txtSmeltValue.text = String(SoulTreasureControl.getInstance.smeltValue);
         m_btnProtected.selected = m_kParent.backpackType == 1;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         m_kParent.backpackType = 0;
         ClearMaterial();
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         DelMaterial(param1);
      }
      
      private function OnBtnAddItem(param1:MouseEvent) : void
      {
         var _loc5_:Dictionary = null;
         var _loc6_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 6 - 1)
         {
            _loc5_ = SoulTreasureControl.getInstance.getQualityDic(_loc3_);
            for each(var _loc2_:String in _loc5_)
            {
               _loc4_ = GameData.g_goodsList.getItem(_loc2_);
               if(_loc4_ && _loc4_.treasureProtect == false && _loc4_.treasureEquip == 0 && AddMaterial(_loc4_) == true)
               {
                  m_kParent.SelectedItem(_loc4_.specId);
                  if(++_loc6_ >= 6)
                  {
                     return;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      private function OnBtnSmeltItemClicked(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc2_:Boolean = false;
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            _loc3_ = GameData.g_goodsList.getItem(m_dicMaterial[_loc4_]);
            if(_loc3_)
            {
               if(_loc3_.quality == 5)
               {
                  _loc2_ = true;
                  break;
               }
            }
            _loc4_++;
         }
         if(!m_alert && _loc2_)
         {
            _loc5_ = new PromptMsgCanCallBack("当前有橙色异宝，确定要进行熔炼？","提示",4);
            _loc5_.yesLabel = "确定";
            _loc5_.yesCallBack = smeltSoulTreasure;
            _loc5_.noLabel = "取消";
            _loc5_.checkLabel = "本次登陆不再提示";
            _loc5_.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
         else
         {
            smeltSoulTreasure();
         }
      }
      
      private function smeltSoulTreasure() : void
      {
         Send.smeltSoulTreasure(m_dicMaterial);
         ClearMaterial();
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      private function OnBtnProtectedClicked(param1:MouseEvent) : void
      {
         m_kParent.backpackType = (m_kParent.backpackType + 1) % 2;
         m_btnProtected.selected = m_kParent.backpackType == 1;
      }
      
      public function AddMaterial(param1:PropBaseData) : Boolean
      {
         if(m_dicSmeltFlag[param1.specId] != null)
         {
            return false;
         }
         for each(var _loc2_:F_GridPack in m_vecItem)
         {
            if(_loc2_.getGridIcon() == null)
            {
               _loc2_.addOrUpdateIcon(param1,6,true);
               m_dicMaterial[_loc2_.gridID] = param1.specId;
               m_dicSmeltFlag[param1.specId] = 1;
               return true;
            }
         }
         return false;
      }
      
      public function DelMaterial(param1:int) : void
      {
         var _loc2_:F_GridPack = m_vecItem[param1 - 1];
         if(_loc2_)
         {
            _loc2_.removeIcon();
            m_kParent.UnSelectedItem(m_dicMaterial[_loc2_.gridID]);
            delete m_dicSmeltFlag[m_dicMaterial[_loc2_.gridID]];
            delete m_dicMaterial[_loc2_.gridID];
         }
      }
      
      public function ClearMaterial() : void
      {
         for each(var _loc1_:F_GridPack in m_vecItem)
         {
            _loc1_.removeIcon();
            m_kParent.UnSelectedItem(m_dicMaterial[_loc1_.gridID]);
            delete m_dicSmeltFlag[m_dicMaterial[_loc1_.gridID]];
            delete m_dicMaterial[_loc1_.gridID];
         }
      }
   }
}

