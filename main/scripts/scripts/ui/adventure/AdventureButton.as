package ui.adventure
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.DisplayTool;
   
   public class AdventureButton extends F_displayPlugin
   {
      
      private var m_button:MovieClip;
      
      private var m_data:AdventureGroup;
      
      private var m_btnAperture:SimpleButton;
      
      private var m_btnNormal:SimpleButton;
      
      private var m_mcEnabled:MovieClip;
      
      private var m_groupId:int;
      
      private var m_enable:Boolean;
      
      private var m_tipItem:F_itemTip;
      
      private var m_openTime:F_label;
      
      public function AdventureButton(param1:MovieClip, param2:MovieClip = null)
      {
         super(param1);
         m_button = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         if(m_button["fla_textOpenTime"])
         {
            m_openTime = new F_label(m_button["fla_textOpenTime"]);
         }
         m_mcEnabled = m_button["fla_mcEnable"] as MovieClip;
         if(m_mcEnabled)
         {
            m_mcEnabled.mouseChildren = false;
            m_mcEnabled.mouseEnabled = false;
         }
         m_button.addEventListener("mouseOut",mouseOutHandler);
         m_button.addEventListener("mouseOver",mouseOverHandler);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         if(!m_data)
         {
            return;
         }
         AdventureTipControl.getInstance().showTip(m_data);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         if(!m_data)
         {
            return;
         }
         AdventureTipControl.getInstance().hideTip();
      }
      
      public function get enable() : Boolean
      {
         return m_enable;
      }
      
      public function update(param1:AdventureGroup) : void
      {
         var _loc3_:AdventureData = null;
         var _loc4_:Array = null;
         var _loc6_:String = null;
         var _loc5_:Array = null;
         var _loc2_:Date = null;
         m_enable = false;
         m_data = param1;
         if(!param1 || param1.enabled == false)
         {
            m_button.mouseChildren = false;
            if(m_openTime)
            {
               m_openTime.visible = false;
            }
            if(m_mcEnabled)
            {
               m_mcEnabled.visible = false;
               DisplayTool.stopMovieClip(m_mcEnabled);
            }
            m_button.filters = ColorTool.FILTER_GREY_COLOR;
            return;
         }
         if(m_mcEnabled)
         {
            m_mcEnabled.visible = true;
            DisplayTool.playMovieClip(m_mcEnabled);
         }
         m_button.filters = null;
         m_button.mouseChildren = true;
         m_enable = true;
         if(this.m_openTime)
         {
            m_openTime.visible = false;
            _loc4_ = m_data.getList();
            _loc6_ = "开放时间:";
            for each(_loc3_ in _loc4_)
            {
               if(_loc3_ && _loc3_.timeList && _loc3_.timeList.length >= 1)
               {
                  _loc6_ += "";
                  _loc2_ = DateManage.getInstance().getCheckedTime();
                  for each(_loc5_ in _loc3_.timeList)
                  {
                     if(!(int(_loc5_[4]) == 1 && !DateManage.getInstance().isHoliday))
                     {
                        _loc6_ = _loc6_ + _loc5_[0] + ":" + (_loc5_[1] > 9 ? _loc5_[1] : "0" + _loc5_[1]) + "-" + _loc5_[2] + ":" + (_loc5_[3] > 9 ? _loc5_[3] : "0" + _loc5_[3]);
                        _loc6_ = _loc6_ + "  ";
                     }
                  }
                  m_openTime.visible = true;
                  m_openTime.text = _loc6_;
                  break;
               }
            }
         }
      }
      
      public function get data() : AdventureGroup
      {
         return m_data;
      }
      
      public function set index(param1:int) : void
      {
         m_groupId = param1;
      }
      
      public function get index() : int
      {
         return m_groupId;
      }
   }
}

