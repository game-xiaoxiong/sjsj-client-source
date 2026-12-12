package func.newOrbment.levelUp
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OneOrbmentSlot;
   import func.orbment.OrbmentModule;
   import func.orbment.OrbmentSoulLineConfig;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class NewOrbmentSlotLevelUp extends F_window
   {
      
      private static const ITEM_COUNT:int = 9;
      
      private var m_silverCost:F_label;
      
      private var m_mcVec:Vector.<NewOrbmentLevelUpCost>;
      
      private var m_mcLevelUpCost:MovieClip;
      
      private var m_selectedSlot:int;
      
      private var m_mcMoneyCost:MovieClip;
      
      private var m_btnLevelUP:F_button;
      
      private var m_mcLevelUpNotEnabled:F_itemTip;
      
      private var m_textLevelDescribe:F_label;
      
      private var m_textDescribe:F_label;
      
      private var m_btnBuyMore:SimpleButton;
      
      public function NewOrbmentSlotLevelUp(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = false;
         m_barType = 2;
         moveable = true;
         this.x = 310;
         this.y = 140;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_LevelUp_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcLevelUpCost = m_mainView["fla_mcLevelUpCost"] as MovieClip;
         m_mcMoneyCost = m_mainView["fla_mcLevelUpCost"]["fla_mcMoneyCost"] as MovieClip;
         m_silverCost = new F_label(m_mcMoneyCost["fla_textSilver"] as TextField);
         m_mcVec = new Vector.<NewOrbmentLevelUpCost>();
         _loc1_ = 0;
         while(_loc1_ < 9)
         {
            m_mcVec.push(new NewOrbmentLevelUpCost(m_mcLevelUpCost["fla_mcCost" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_btnLevelUP = new F_button(m_mainView["fla_btnLevelUp"] as SimpleButton);
         m_btnBuyMore = m_mainView["fla_btnBuyMore"] as SimpleButton;
         m_mcLevelUpNotEnabled = new F_itemTip(m_mainView["fla_mcLevelUpNotEnabled"] as MovieClip);
         m_textLevelDescribe = new F_label(m_mcLevelUpCost["fla_textLevelDescribe"]);
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"]);
         m_btnLevelUP.addEventListener("click",onLevelUp);
         m_btnBuyMore.addEventListener("click",onBuyMore);
      }
      
      private function onBuyMore(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      private function onLevelUp(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().orbmentUseWay = 2;
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         OrbmentModule.getInstance().cacheorbmentUseGet = "星魂孔Lv" + (_loc2_.ball.getSlotLevel(m_selectedSlot % 10) + 1);
         NewOrbmentControl.getInstance().requestSave();
         OrbmentModule.getInstance().requestLevelUpForAll(NewOrbmentControl.getInstance().panelData.slotId,m_selectedSlot);
      }
      
      public function refresh() : void
      {
         var _loc3_:Object = null;
         if(!this.isPopUp)
         {
            return;
         }
         if(!this.m_loadCompleted)
         {
            return;
         }
         m_selectedSlot = NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot;
         var _loc6_:int = OrbmentModule.getInstance().checkCanLevelUpBySoulSlotIdAndOrbmentSlotId(NewOrbmentControl.getInstance().panelData.slotId,NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot % 10);
         var _loc7_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc4_:OneOrbmentSlot = OrbmentSoulLineConfig.getInstance().getSlotData(_loc7_.ball.itemId,m_selectedSlot % 10);
         var _loc2_:int = int(_loc7_.ball.getSlotLevel(m_selectedSlot % 10));
         var _loc5_:Array = OrbmentSoulLineConfig.getInstance().getSoulLevelUpCostByLinkOrder(_loc4_.linkOrder,_loc2_ + 1);
         var _loc1_:int = 0;
         m_mcMoneyCost.visible = false;
         for each(_loc3_ in _loc5_)
         {
            if(_loc3_.id == 2 || _loc3_.id == 1)
            {
               m_mcMoneyCost.visible = true;
               this.m_silverCost.text = String(_loc3_.count);
            }
            else
            {
               this.m_mcVec[_loc1_].resetData(_loc3_.id,_loc3_.count);
               this.m_mcVec[_loc1_].visible = true;
               _loc1_++;
            }
         }
         _loc1_;
         while(_loc1_ < 9)
         {
            this.m_mcVec[_loc1_].visible = false;
            _loc1_++;
         }
         var _loc8_:String = "";
         if(_loc2_ == 5)
         {
            this.m_mcLevelUpCost.visible = false;
            this.m_textDescribe.visible = true;
            this.m_btnBuyMore.visible = false;
            this.m_btnLevelUP.visible = false;
            this.m_mcLevelUpNotEnabled.visible = true;
         }
         else if(_loc6_ != 0)
         {
            this.m_btnLevelUP.visible = false;
            this.m_mcLevelUpNotEnabled.visible = true;
            if(_loc6_ == 4 || _loc6_ == 5)
            {
               this.m_mcLevelUpCost.visible = true;
               this.m_textDescribe.visible = false;
               this.m_btnBuyMore.visible = true;
            }
            else
            {
               this.m_mcLevelUpCost.visible = false;
               this.m_textDescribe.visible = true;
               this.m_btnBuyMore.visible = false;
            }
         }
         else
         {
            this.m_mcLevelUpCost.visible = true;
            this.m_textDescribe.visible = false;
            this.m_btnBuyMore.visible = true;
            this.m_btnLevelUP.visible = true;
            this.m_mcLevelUpNotEnabled.visible = false;
         }
         switch(_loc6_)
         {
            case 0:
               if(_loc2_ == 0)
               {
                  this.m_textLevelDescribe.text = "未开封->Lv1";
               }
               else if(_loc2_ < 5)
               {
                  this.m_textLevelDescribe.text = "Lv" + _loc2_ + "->Lv" + (_loc2_ + 1);
               }
               else
               {
                  _loc8_ = "星魂插槽已升至最高级";
               }
               break;
            case 1:
               _loc8_ = "还没有选择插槽";
               break;
            case 2:
               _loc8_ = "没有选择武魂";
               break;
            case 3:
               _loc8_ = "武魂的星魂信息未获得";
               break;
            case 4:
               if(_loc2_ == 0)
               {
                  this.m_textLevelDescribe.text = "未开封->Lv1";
               }
               else if(_loc2_ < 5)
               {
                  this.m_textLevelDescribe.text = "Lv" + _loc2_ + "->Lv" + (_loc2_ + 1);
               }
               _loc8_ = "铜币不足";
               break;
            case 5:
               if(_loc2_ == 0)
               {
                  this.m_textLevelDescribe.text = "未开封->Lv1";
               }
               else if(_loc2_ < 5)
               {
                  this.m_textLevelDescribe.text = "Lv" + _loc2_ + "->Lv" + (_loc2_ + 1);
               }
               _loc8_ = "星魂碎片不足";
               break;
            case 6:
               _loc8_ = "武魂等级需要达到" + _loc4_.openLevel + "级";
               break;
            case 7:
               _loc8_ = "前置插槽未开,请先开封前一个插槽";
               break;
            default:
               _loc8_ = "未知错误，无法升级";
         }
         this.m_textDescribe.text = _loc8_;
         this.m_mcLevelUpNotEnabled.tipContent = _loc8_;
      }
   }
}

