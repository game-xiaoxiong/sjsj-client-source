package func.passTitle
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.passTitle.data.PassTitleData;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class PassTitleItem
   {
      
      private var m_content:MovieClip;
      
      private var m_passTitleData:PassTitleData;
      
      private var m_name:F_label;
      
      private var m_title:int;
      
      private var m_mcTitle:MovieClip;
      
      private var m_SclectTitle:MovieClip;
      
      private var m_mcTag:MovieClip;
      
      private var m_itemTip:F_itemTip;
      
      private var m_bitmapTitle:Bitmap;
      
      private var m_nationId:int;
      
      private var index:int;
      
      private var leftDay:int = 0;
      
      private var m_fromCategory:int;
      
      public function PassTitleItem(param1:MovieClip, param2:PassTitleData, param3:int)
      {
         super();
         m_content = param1;
         m_passTitleData = param2;
         m_fromCategory = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_name = new F_label(m_content["fla_titleName"] as TextField);
         m_SclectTitle = m_content["fla_mcSclectTitle"] as MovieClip;
         m_SclectTitle.visible = false;
         m_itemTip = new F_itemTip(m_content);
         m_mcTag = m_content["fla_mcTag"];
         index = m_mcTag.parent.getChildIndex(this.m_mcTag);
         m_mcTag.gotoAndStop(1);
         m_mcTag.addEventListener("click",onBuy);
         m_content.buttonMode = true;
         m_content.addEventListener("click",onClick);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc3_:MallData = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         _loc3_ = MallDataControl.getInstance().getMallDataByIndex(m_passTitleData.mallId);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc5_:Array = _loc3_.specialParam;
         if(m_passTitleData.mallId != 0 && m_fromCategory == 2)
         {
            _loc2_ = PassTitleControl.getInstance().m_limitTitleList;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_][0] == m_passTitleData.mallId && _loc2_[_loc4_][1] >= _loc5_[1])
               {
                  PromptControl.getInstance().autoDestroyText("该称号仅限购买" + _loc5_[1] + "次");
                  return;
               }
               _loc4_++;
            }
            ShopControl.getInstance().openBuyWindow(_loc3_.prop,2,0,_loc3_,true);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_passTitleData.tage == 1 || m_passTitleData.tage == 3)
         {
            PassTitleControl.getInstance().selectTitleTage = m_passTitleData.id;
            PassTitleControl.getInstance().selectTitleId = m_passTitleData.titleId;
            PassTitleControl.getInstance().selectNation = m_passTitleData.nation;
            PassTitleControl.selectType = m_passTitleData.tag == 1 ? 2 : 1;
            PassTitleControl.getInstance().updateSelectItem();
         }
      }
      
      public function setShow(param1:Boolean = true) : void
      {
         m_content.visible = param1;
      }
      
      public function setData(param1:PassTitleData, param2:int = 1, param3:int = 0) : void
      {
         m_passTitleData = param1;
         m_nationId = param2;
         leftDay = param3;
         this.initData();
      }
      
      private function initData() : void
      {
         var _loc2_:String = null;
         _loc2_ = null;
         if(!m_passTitleData)
         {
            return;
         }
         var _loc1_:String = StringUtil.replace(m_passTitleData.getWay,"\\n","\n");
         if(leftDay > 0)
         {
            m_itemTip.tipContent = "<font color=\'#33FF00\'>获取途径:</font>\n<font color=\'#ff0000\'>剩余天数:" + leftDay + "天</font>\n" + _loc1_;
         }
         else
         {
            m_itemTip.tipContent = "<font color=\'#33FF00\'>获取途径:</font>\n" + _loc1_;
         }
         if(m_passTitleData.tage == 3)
         {
            m_mcTag.visible = false;
         }
         else
         {
            m_mcTag.gotoAndStop(m_passTitleData.tage + 1);
            m_mcTag.visible = true;
         }
         if(this.m_bitmapTitle && this.m_bitmapTitle.parent)
         {
            this.m_bitmapTitle.parent.removeChild(this.m_bitmapTitle);
            this.m_bitmapTitle = null;
         }
         if(this.m_mcTitle && this.m_mcTitle.parent)
         {
            this.m_mcTitle.parent.removeChild(this.m_mcTitle);
            this.m_mcTitle = null;
         }
         if(m_passTitleData.showType == 2)
         {
            if(m_passTitleData.tag == 1)
            {
               _loc2_ = getPassTitleIndex(m_passTitleData.titleId);
            }
            else
            {
               _loc2_ = PassTitleData.getTitleResId(m_passTitleData.titleId);
            }
            m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc2_) as MovieClip;
            m_mcTitle.x = m_name.x + 15;
            m_mcTitle.y = m_name.y;
            m_mcTitle.scaleX = m_passTitleData.scale;
            m_mcTitle.scaleY = m_passTitleData.scale;
            m_content.addChildAt(m_mcTitle,index - 1);
         }
         else
         {
            m_bitmapTitle = new Bitmap();
            _loc2_ = getPassTitleIndex(m_passTitleData.titleId);
            m_bitmapTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc2_);
            m_bitmapTitle.x = m_name.x + 15;
            m_bitmapTitle.y = m_name.y + 10;
            m_bitmapTitle.scaleX = m_passTitleData.scale;
            m_bitmapTitle.scaleY = m_passTitleData.scale;
            m_content.addChildAt(m_bitmapTitle,index - 1);
         }
         setSelect();
      }
      
      public function setSelect() : void
      {
         if(m_passTitleData && (m_passTitleData.tage == 3 || m_passTitleData.tage == 1))
         {
            m_SclectTitle.visible = PassTitleControl.getInstance().selectTitleTage == m_passTitleData.id;
         }
         else
         {
            m_SclectTitle.visible = false;
         }
      }
      
      public function cleanSelect() : void
      {
         PassTitleControl.getInstance().selectTitleTage = -1;
         PassTitleControl.getInstance().selectTitleId = -1;
         m_SclectTitle.visible = false;
      }
      
      public function removeSelect() : void
      {
         m_content.removeEventListener("click",onClick);
      }
      
      private function getPassTitleIndex(param1:int) : String
      {
         var _loc2_:String = null;
         switch(m_nationId - 1)
         {
            case 0:
               _loc2_ = m_passTitleData.nation + "_" + PassTitleData.getTitleResId(param1);
               break;
            case 1:
               _loc2_ = "1_" + PassTitleData.getTitleResId(param1);
               break;
            case 2:
               _loc2_ = "2_" + PassTitleData.getTitleResId(param1);
               break;
            case 3:
               _loc2_ = "3_" + PassTitleData.getTitleResId(param1);
               break;
            case 4:
               _loc2_ = "4_" + PassTitleData.getTitleResId(param1);
               break;
            case 5:
               _loc2_ = "_" + PassTitleData.getTitleResId(param1);
               break;
            default:
               _loc2_ = "0_0";
         }
         if(param1 == 17 || param1 == 18 || param1 == 19 || param1 == 20)
         {
            _loc2_ = PassTitleData.getTitleResId(param1);
         }
         if(m_passTitleData.tag != 2)
         {
            _loc2_ = m_passTitleData.resId;
         }
         return _loc2_;
      }
   }
}

