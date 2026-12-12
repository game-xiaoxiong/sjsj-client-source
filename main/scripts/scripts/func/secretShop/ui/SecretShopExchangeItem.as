package func.secretShop.ui
{
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoCfg;
   import func.expedTreeman.ExpedTreemanControl;
   import func.secretShop.SecretShopControl;
   import func.secretShop.data.SecretShopConfigDataItem;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonExchangeItem;
   import ui.commonComponent.CommonExchangeItemData;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class SecretShopExchangeItem extends CommonExchangeItem
   {
      
      private var m_mcTreasure:MovieClip;
      
      private var m_uiIndex:int;
      
      private var m_type:String;
      
      private var m_needCount:int;
      
      private var m_txtBtnName:TextField;
      
      public function SecretShopExchangeItem(param1:MovieClip, param2:int)
      {
         super(param1);
         m_uiIndex = param2;
         m_mcTreasure = m_content["fla_mcTreasure"];
         m_txtBtnName = m_content["fla_txtBtnName"] as TextField;
         m_txtBtnName.mouseEnabled = false;
         m_mcTreasure.visible = false;
         m_mcTreasure.mouseChildren = false;
         m_mcTreasure.mouseEnabled = false;
      }
      
      override public function abs_checkExchanged() : Boolean
      {
         return SecretShopControl.getInstance().funcData.shopItemArr[m_uiIndex - 1].buyed;
      }
      
      override public function abs_checkPackEnable() : Boolean
      {
         return super.abs_checkPackEnable();
      }
      
      override public function set exchangeItemData(param1:CommonExchangeItemData) : void
      {
         super.exchangeItemData = param1;
         m_needCount = m_exchangeItemData.resNum;
         m_type = GameData.g_propList.getProp(m_exchangeItemData.resType).name;
         m_mcTreasure.visible = (param1 as SecretShopConfigDataItem).isTreasure;
         switch((m_exchangeItemData as SecretShopConfigDataItem).exchangeType - 1)
         {
            case 0:
               m_txtBtnName.text = "购 买";
               break;
            case 1:
               m_txtBtnName.text = "兑 换";
         }
      }
      
      override public function abs_checkResEnable() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:SecretShopConfigDataItem = m_exchangeItemData as SecretShopConfigDataItem;
         switch(m_exchangeItemData.resType)
         {
            case 1:
            case 2:
               _loc2_ = int(MoneyControl.getInstance().copper);
               break;
            case 3:
               _loc2_ = int(MoneyControl.getInstance().gold);
               break;
            case 83:
               _loc2_ = int(MoneyControl.getInstance().tael);
               break;
            case 30113:
               _loc2_ = ExpedTreemanControl.getInatance().itemCount;
               break;
            default:
               _loc1_ = ChuoChuoWoCfg.AVATAR_ARR.indexOf(m_exchangeItemData.resType) + 1;
               _loc2_ = DataBackpackControl.getInstance().getCountBySubType(m_exchangeItemData.resType);
         }
         if(_loc2_ >= m_needCount)
         {
            return true;
         }
         return false;
      }
      
      override public function abs_exchange() : void
      {
         super.abs_exchange();
         var _loc3_:SecretShopConfigDataItem = m_exchangeItemData as SecretShopConfigDataItem;
         var _loc2_:String = StringUtil.format("是否消耗{0}个{1}购买以下物品",m_needCount,m_type);
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
         _loc1_.yesLabel = "确认";
         _loc1_.noLabel = "取消";
         _loc1_.pustProp(_loc3_.prop);
         if(_loc3_.prop.ItemKind1 == 18 || _loc3_.prop.ItemKind1 == 19)
         {
            _loc1_.tipContent = "觉醒物品请在远航【材料背包】中查看";
         }
         _loc1_.yesCallBack = onRequestExchange;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function onRequestExchange() : void
      {
         SecretShopControl.getInstance().requestShopping(m_uiIndex);
      }
      
      override public function abs_lackOfRes() : void
      {
         var _loc1_:String = null;
         super.abs_lackOfRes();
         try
         {
            _loc1_ = GameData.g_propList.getProp(m_exchangeItemData.resType).name;
            PromptControl.getInstance().autoDestroyText(_loc1_ + "不足");
         }
         catch(error:Error)
         {
         }
      }
      
      override public function updateItem() : void
      {
         super.updateItem();
      }
      
      public function updateIcon(param1:int) : void
      {
         if(m_mcItemGrid)
         {
            m_mcItemGrid.render(param1);
         }
      }
   }
}

