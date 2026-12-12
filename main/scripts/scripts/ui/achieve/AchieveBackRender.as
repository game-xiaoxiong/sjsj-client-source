package ui.achieve
{
   import cfg.Global;
   import control.AchieveControl;
   import control.data.DataMedalControl;
   import control.load.ResetBitmap;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class AchieveBackRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_textDec:F_label;
      
      private var m_textPoint:F_label;
      
      private var m_textPrice:F_label;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_gridRewardArr:Vector.<F_absGrid>;
      
      private var m_obj:Array;
      
      private var m_arr:Array;
      
      public function AchieveBackRender()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_BackRender") as MovieClip;
         m_textDec = new F_label(m_achRender["fla_textName"]);
         m_textPoint = new F_label(m_achRender["fla_textPoint"]);
         m_textPrice = new F_label(m_achRender["fla_textPrice"]);
         m_mcGot = m_achRender["fla_mcGot"] as MovieClip;
         m_mcType = m_achRender["fla_mcMoneyType"] as MovieClip;
         m_btnGet = m_achRender["fla_btnGot"];
         m_gridRewardArr = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_gridRewardArr.push(new F_absGrid(_loc1_,m_achRender["fla_mcIcon" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_mcGot.visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      private function onBackUpdate(param1:LocalEvent) : void
      {
         var _loc2_:Array = null;
         if(this.m_obj && param1.Parameter as Array)
         {
            _loc2_ = param1.Parameter;
            if(this.m_obj[0] == _loc2_[0])
            {
               m_textPoint.htmlText = "可找回(<font color=\'#FF0000\'>" + _loc2_[1] + "</font>/" + m_obj[1] + ")";
            }
         }
      }
      
      private function initListener() : void
      {
         m_achRender.addEventListener("mouseOver",onMouseOver);
         m_achRender.addEventListener("mouseOut",onMouseOut);
         m_btnGet.addEventListener("click",onClick);
         Global.g_LocalEvents.addEventListener("ACHIEVE_BACK_UPDATE",onBackUpdate);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_btnGet.removeEventListener("doubleClick",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         AchieveControl.getInstance().requestPassMissRetrieve(m_obj[0],m_obj[3],m_arr[1]);
      }
      
      private function onOk() : void
      {
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      override public function newInstance() : *
      {
         return new AchieveBackRender();
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         m_obj = param1;
         var _loc2_:Object = DataMedalControl.getInstance().getRewardDataByPassId(m_obj[0],m_obj[3]);
         if(_loc2_)
         {
            m_arr = StringUtil.extractStringToArray(_loc2_["Cost"]);
            if(m_mcType.numChildren > 0)
            {
               m_mcType.removeChildAt(0);
            }
            switch(int(m_arr[0]) - 1)
            {
               case 0:
                  m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Copper"));
                  break;
               case 1:
                  m_mcType.addChild(new ResetBitmap("SJ_Money_Type_BindCopper"));
                  break;
               case 2:
                  m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Gold"));
                  break;
               case 8:
                  m_mcType.addChild(new ResetBitmap("SJ_Money_Type_CatCoin"));
                  break;
               case 9:
                  m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Tael"));
            }
            m_textDec.text = _loc2_["PassName"];
            m_textPrice.text = m_arr[1];
            m_textPoint.htmlText = "可找回(<font color=\'#FF0000\'>" + m_obj[2] + "</font>/" + m_obj[1] + ")";
            _loc5_ = StringUtil.extractStringToNumberInArray(_loc2_["Reward"]);
            _loc3_ = 0;
            while(_loc3_ < 4)
            {
               _loc4_ = _loc5_[_loc3_];
               if(_loc4_)
               {
                  m_gridRewardArr[_loc3_].visible = true;
                  m_gridRewardArr[_loc3_].addOrUpdateIconByIdAndNum(_loc4_[0],_loc4_[1]);
               }
               else
               {
                  m_gridRewardArr[_loc3_].visible = false;
               }
               _loc3_++;
            }
            if(m_obj[2] == 0)
            {
               m_mcGot.visible = true;
               m_btnGet.visible = false;
            }
            else
            {
               m_mcGot.visible = false;
               m_btnGet.visible = true;
            }
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 3;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_achRender.hasEventListener("mouseOver"))
         {
            removeListener();
         }
      }
   }
}

