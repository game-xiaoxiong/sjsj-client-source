package com.page
{
   import com.utils.DisplayUtil;
   import flash.display.InteractiveObject;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class PageManager extends EventDispatcher implements IPageManager
   {
      
      private var datas:Array;
      
      private var itemList:Vector.<IPageItem>;
      
      private var _currentPage:int;
      
      private var btnNext:InteractiveObject;
      
      private var btnPrev:InteractiveObject;
      
      private var totalItem:int;
      
      private var numItem:int;
      
      private var callBack:Function;
      
      public function PageManager(prev:InteractiveObject, next:InteractiveObject, items:Vector.<IPageItem>, call:Function = null)
      {
         super();
         this.btnPrev = prev;
         this.btnNext = next;
         this.itemList = items;
         this._currentPage = 0;
         this.numItem = this.itemList.length;
         this.callBack = call;
      }
      
      public function get currentPage() : int
      {
         return this.totalPage > 0 ? int(int(this._currentPage / this.numItem) + 1) : 0;
      }
      
      public function get totalPage() : int
      {
         return Math.ceil(this.totalItem / this.numItem);
      }
      
      public function set dataProvider(datas:Array) : void
      {
         this.datas = datas;
         this.totalItem = this.datas.length;
         this._currentPage = 0;
         this.btnPrev.addEventListener(MouseEvent.CLICK,this.prevHandler);
         this.btnNext.addEventListener(MouseEvent.CLICK,this.nextHandler);
         this.updateDisplay();
      }
      
      public function getData() : Array
      {
         return this.datas;
      }
      
      public function setDataAndPage(arrDatas:Array, iPage:int) : void
      {
         this.datas = arrDatas;
         this.totalItem = this.datas.length;
         if(iPage > this.totalPage)
         {
            iPage = this.totalPage;
         }
         iPage = iPage <= 0 ? 1 : iPage;
         this._currentPage = (iPage - 1) * this.numItem;
         if(!this.btnPrev.hasEventListener(MouseEvent.CLICK))
         {
            this.btnPrev.addEventListener(MouseEvent.CLICK,this.prevHandler);
         }
         if(!this.btnNext.hasEventListener(MouseEvent.CLICK))
         {
            this.btnNext.addEventListener(MouseEvent.CLICK,this.nextHandler);
         }
         this.updateDisplay();
      }
      
      public function dispose() : void
      {
         this.itemList = null;
         this.btnPrev.removeEventListener(MouseEvent.CLICK,this.prevHandler);
         this.btnNext.removeEventListener(MouseEvent.CLICK,this.nextHandler);
         this.btnPrev = null;
         this.btnNext = null;
         this.datas = null;
      }
      
      private function nextHandler(event:MouseEvent) : void
      {
         if(this._currentPage + this.numItem >= this.totalItem)
         {
            return;
         }
         this._currentPage += this.numItem;
         this.updateDisplay();
      }
      
      private function updateDisplay() : void
      {
         var item:IPageItem = null;
         var currentItem:int = 0;
         var maxItem:int = this._currentPage + this.numItem;
         maxItem = maxItem > this.totalItem ? this.totalItem : maxItem;
         var len:int = int(this.itemList.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this.itemList[i] as IPageItem;
            currentItem = i + this._currentPage;
            if(currentItem < maxItem)
            {
               item.setData(this.datas[currentItem] as Object);
            }
            else
            {
               item.clearData();
            }
         }
         if(this._currentPage - this.numItem < 0)
         {
            this.btnPrev.mouseEnabled = false;
            DisplayUtil.applyGray(this.btnPrev);
         }
         else
         {
            this.btnPrev.mouseEnabled = true;
            DisplayUtil.clearGray(this.btnPrev);
         }
         if(this._currentPage + this.numItem >= this.totalItem)
         {
            this.btnNext.mouseEnabled = false;
            DisplayUtil.applyGray(this.btnNext);
         }
         else
         {
            this.btnNext.mouseEnabled = true;
            DisplayUtil.clearGray(this.btnNext);
         }
         this.callBack();
      }
      
      private function prevHandler(event:MouseEvent) : void
      {
         if(this._currentPage - this.numItem < 0)
         {
            return;
         }
         this._currentPage -= this.numItem;
         this.updateDisplay();
      }
   }
}

